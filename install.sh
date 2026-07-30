#!/usr/bin/env bash
# install.sh — pull every skill listed in README.md and link/copy it into the
# three major Agent-Skills-compatible runtimes.
#
# Default: install into all three of Claude Code, Cursor, and Codex CLI as
# symlinks (so a re-pull updates everything). Override with flags.
#
#   ./install.sh                          # all 3 harnesses, symlinked
#   ./install.sh --claude                 # Claude Code only
#   ./install.sh --cursor --codex --copy  # Cursor + Codex, full copies
#   ./install.sh --dry-run                # show what would happen, change nothing
#   ./install.sh --clean                  # remove every skill that was installed by us
#
# What "us" means: the script tags each installed folder with a marker file
# so --clean only removes things this script put there. Nothing manually
# placed in your skills dirs is touched.

set -euo pipefail

# ----- harness install paths (per official docs as of 2026) ----------------
CLAUDE_DIR="${HOME}/.claude/skills"
CURSOR_DIR="${HOME}/.cursor/skills"
CODEX_DIR="${HOME}/.agents/skills"

# ----- script-local paths ---------------------------------------------------
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &>/dev/null && pwd )"
CACHE_DIR="${SCRIPT_DIR}/.cache/repos"
README="${SCRIPT_DIR}/README.md"
MARKER=".installed-by-awesome-agentic-skills"

# ----- defaults -------------------------------------------------------------
WANT_CLAUDE=false
WANT_CURSOR=false
WANT_CODEX=false
MODE="symlink"     # or "copy"
DRY_RUN=false
CLEAN=false
ANY_HARNESS_FLAG=false

# ----- arg parse ------------------------------------------------------------
usage() {
  sed -n '1,/^set -e/p' "$0" | sed -n '2,/^$/p' | sed 's/^# \{0,1\}//'
  exit "${1:-0}"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --claude)  WANT_CLAUDE=true; ANY_HARNESS_FLAG=true ;;
    --cursor)  WANT_CURSOR=true; ANY_HARNESS_FLAG=true ;;
    --codex)   WANT_CODEX=true;  ANY_HARNESS_FLAG=true ;;
    --all)     WANT_CLAUDE=true; WANT_CURSOR=true; WANT_CODEX=true; ANY_HARNESS_FLAG=true ;;
    --copy)    MODE="copy" ;;
    --symlink) MODE="symlink" ;;
    --dry-run) DRY_RUN=true ;;
    --clean)   CLEAN=true ;;
    -h|--help) usage 0 ;;
    *) echo "unknown flag: $1" >&2; usage 1 ;;
  esac
  shift
done

# If no harness flag was given, default to all three
if ! $ANY_HARNESS_FLAG; then
  WANT_CLAUDE=true; WANT_CURSOR=true; WANT_CODEX=true
fi

# ----- helpers --------------------------------------------------------------
log()  { printf '  %s\n' "$*"; }
note() { printf '\n== %s\n' "$*"; }
warn() { printf 'warn: %s\n' "$*" >&2; }
die()  { printf 'error: %s\n' "$*" >&2; exit 1; }

# Resolve target dirs into an array of "name|path" so we can iterate
TARGETS=()
$WANT_CLAUDE && TARGETS+=("claude|${CLAUDE_DIR}")
$WANT_CURSOR && TARGETS+=("cursor|${CURSOR_DIR}")
$WANT_CODEX  && TARGETS+=("codex|${CODEX_DIR}")
[[ ${#TARGETS[@]} -gt 0 ]] || die "no harnesses selected"

ensure_dir() {
  local d="$1"
  if $DRY_RUN; then return; fi
  mkdir -p "$d"
}

# Extract the skill name from a SKILL.md's YAML frontmatter. Looks for the
# first `name:` key inside the leading `---` block. Falls back to the parent
# directory name if no `name` is set.
skill_name_from() {
  local skill_md="$1"
  awk '
    BEGIN { in_fm = 0; depth = 0 }
    /^---[[:space:]]*$/ { depth++; if (depth >= 2) exit; in_fm = 1; next }
    in_fm && /^[Nn]ame:/ {
      sub(/^[Nn]ame:[[:space:]]*/, "")
      gsub(/^"|"$/, "")
      gsub(/^\x27|\x27$/, "")
      print
      exit
    }
  ' "$skill_md"
}

# Pull repo links from README.md. Lines in skill sections have shape:
#   - [Skill Name](https://github.com/owner/repo) - …
# Skip the `## Related` section since those are sibling lists, not skills.
extract_repos() {
  awk '
    /^## / {
      heading = $0
      sub(/^## /, "", heading)
      in_related = (heading == "Related") ? 1 : 0
      next
    }
    !in_related && /^- \[/ {
      # Match GitHub repo URLs only — skip Anthropic non-github links, badge, etc.
      if (match($0, /https:\/\/github\.com\/[^\/)]+\/[^\/)]+/)) {
        repo = substr($0, RSTART, RLENGTH)
        sub(/\.git$/, "", repo)
        print repo
      }
    }
  ' "$README" | sort -u
}

# Clean: walk each target dir, find anything bearing our marker, rm.
do_clean() {
  for t in "${TARGETS[@]}"; do
    local name="${t%%|*}" dir="${t##*|}"
    [[ -d "$dir" ]] || continue
    note "cleaning $name ($dir)"
    while IFS= read -r marker; do
      local skill_dir
      skill_dir="$(dirname "$marker")"
      log "remove $skill_dir"
      $DRY_RUN || rm -rf "$skill_dir"
    done < <(find "$dir" -name "$MARKER" -type f 2>/dev/null)
  done
}

if $CLEAN; then
  do_clean
  exit 0
fi

# ----- main pipeline --------------------------------------------------------
command -v git >/dev/null || die "git not found"
ensure_dir "$CACHE_DIR"
for t in "${TARGETS[@]}"; do ensure_dir "${t##*|}"; done

REPOS=()
while IFS= read -r repo_url; do
  REPOS+=("$repo_url")
done < <(extract_repos)
[[ ${#REPOS[@]} -gt 0 ]] || die "no skill repos found in README.md"

note "found ${#REPOS[@]} skill repo(s) in README"
for r in "${REPOS[@]}"; do log "  $r"; done

# Stats counters
TOTAL_SKILLS=0
TOTAL_INSTALLS=0
COLLISIONS=0

# Walk each repo: clone (or update) into cache, find every SKILL.md, install
# the containing folder into each selected target.
for repo_url in "${REPOS[@]}"; do
  owner_repo="${repo_url#https://github.com/}"
  owner="${owner_repo%%/*}"
  reponame="${owner_repo##*/}"
  repodir="${CACHE_DIR}/${owner}/${reponame}"

  note "$owner/$reponame"
  if [[ -d "$repodir/.git" ]]; then
    log "update existing clone"
    $DRY_RUN || git -C "$repodir" pull --quiet --ff-only || warn "  pull failed, keeping existing"
  else
    log "clone $repo_url"
    $DRY_RUN || git clone --quiet --depth=1 "$repo_url" "$repodir" || { warn "  clone failed, skipping"; continue; }
  fi

  $DRY_RUN && continue

  # Find every SKILL.md. Some repos are single-skill (root SKILL.md), others
  # are collections (many SKILL.md files in subdirs).
  while IFS= read -r skill_md; do
    skill_dir="$(dirname "$skill_md")"
    # Skip vendored/.git/node_modules paths
    case "$skill_dir" in
      */.git/*|*/node_modules/*|*/.cache/*) continue ;;
    esac
    skill_name="$(skill_name_from "$skill_md")"
    if [[ -z "$skill_name" ]]; then
      skill_name="$(basename "$skill_dir")"
    fi
    # Sanitize: lowercase, hyphens only
    safe_name="$(printf '%s' "$skill_name" | tr '[:upper:] ' '[:lower:]-' | tr -cd 'a-z0-9._-')"
    [[ -n "$safe_name" ]] || safe_name="$(basename "$skill_dir")"

    TOTAL_SKILLS=$((TOTAL_SKILLS+1))
    for t in "${TARGETS[@]}"; do
      harness_name="${t%%|*}"
      harness_dir="${t##*|}"
      target="${harness_dir}/${safe_name}"
      if [[ -e "$target" || -L "$target" ]]; then
        # Collision: another repo's skill claimed this name first. Suffix with
        # owner__reponame to disambiguate.
        target="${harness_dir}/${owner}__${reponame}__${safe_name}"
        COLLISIONS=$((COLLISIONS+1))
        warn "  name collision on '$safe_name' in $harness_name; using '${owner}__${reponame}__${safe_name}'"
      fi
      log "$harness_name: install $safe_name (from $owner/$reponame)"
      rm -rf "$target"
      if [[ "$MODE" == "symlink" ]]; then
        ln -s "$(realpath "$skill_dir")" "$target"
      else
        cp -r "$skill_dir" "$target"
      fi
      touch "$target/$MARKER"
      TOTAL_INSTALLS=$((TOTAL_INSTALLS+1))
    done
  done < <(find "$repodir" -name SKILL.md -type f)
done

note "summary"
log "skills discovered:   $TOTAL_SKILLS"
log "install operations:  $TOTAL_INSTALLS (across ${#TARGETS[@]} harness(es))"
log "name collisions:     $COLLISIONS"
log "mode:                $MODE"
log "cache:               $CACHE_DIR"
for t in "${TARGETS[@]}"; do
  name="${t%%|*}"; dir="${t##*|}"
  count=$(find "$dir" -maxdepth 2 -name "$MARKER" 2>/dev/null | wc -l)
  log "$name: $count skill(s) at $dir"
done
