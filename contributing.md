# Contributing to Awesome Agentic Skills

Thanks for wanting to help make this list better. A few rules keep the list useful for everyone.

## What belongs here

Only **Agent Skills** that are:

- **Useful and well-scoped** — the skill solves a specific, recurring problem for a real agent runtime. Not a wishlist, not a marketing page, not a tutorial dressed up as a skill.
- **Actually working** — you (or another contributor) have run it successfully. We don't list skills that haven't been validated.
- **Documented** — has a `SKILL.md` with a clear name, description, and trigger conditions. A reader should be able to understand what it does in 30 seconds.
- **Maintained** — last meaningful commit within the past 12 months, or explicitly marked as stable/feature-complete by the author.
- **Open-source** — the skill source is publicly visible. Closed marketplaces with paywalled skills don't qualify.

If you can't honestly recommend the skill to a friend, don't add it.

## What does NOT belong

- AI-generated curation. Each entry must be added by a person who has actually tried the skill.
- Duplicates of existing entries.
- Unmaintained, archived, or deprecated skills.
- Skills that don't follow the `SKILL.md` convention (e.g. plain instruction docs, prompts, or system messages without the agentic-skill packaging).
- Wishlist items, prototypes that don't work, or "coming soon" placeholders.
- Self-promotion of unrelated tools, channels, or services.

## How to add a skill

1. Fork the repo.
2. Add your entry to the appropriate section in [readme.md](README.md). If no section fits, propose a new one in the same PR.
3. Format each entry as:

   ```
   - [Skill Name](link) - One-sentence description starting with a capital letter and ending with a period.
   ```

   - `Skill Name` — Title Case. Keep it short. Match the name in the skill's `SKILL.md` frontmatter where possible.
   - `link` — direct URL to the skill (its repo, folder, or marketplace listing).
   - `description` — what problem it solves and the runtime(s) it targets, in one line. Don't restate "skill" — context is implied.

   Examples:

   ```
   - [Security Review](https://github.com/example/security-review-skill) - Audit pending changes for OWASP-style vulnerabilities on PR open. Claude Code, Codex.
   - [Status Line](https://github.com/example/statusline-skill) - Configures shell statuslines based on agent role and context budget.
   ```

4. Keep entries inside each section sorted alphabetically by name (case-insensitive).
5. Open a pull request. Use the title `Add <Skill Name>` for new entries, `Update <Skill Name>` for edits, or `Remove <Skill Name>` for deletions.

## Pull request checklist

Before submitting, confirm each of these:

- [ ] The skill follows the `SKILL.md` convention (YAML frontmatter with at minimum `name` and `description`).
- [ ] I have used the skill myself, or seen it work in someone else's agent run, in the last 90 days.
- [ ] The entry sits in the right section, sorted alphabetically.
- [ ] The description is one sentence, starts with a capital, ends with a period.
- [ ] The link points at canonical source (not a fork unless the fork is the maintained version).
- [ ] The skill is open-source or at minimum publicly inspectable.
- [ ] I'm not the sole author of the skill being added, OR I'm submitting on the strength of community feedback rather than self-promotion.

PRs that fail one of these get a comment asking for the fix, not an automatic merge. We'd rather wait than ship a weak entry.

## Reporting a stale or broken skill

If an entry stops working, the repo is archived, or the author has explicitly deprecated it, please open an issue titled `Stale: <Skill Name>`. We'll verify and remove. Bonus points if you open the removal PR yourself.

## Section structure

The current sections cover the major task domains. New sections are welcome when:

- There are at least 3 candidate entries that fit, AND
- The category isn't already well-covered by an existing section.

Propose new sections in a PR alongside your first entry rather than opening an empty bucket.

## Quality bar — the awesome manifesto

This list follows the [Awesome manifesto](https://github.com/sindresorhus/awesome/blob/main/awesome.md). The headline rule: *only put stuff on the list that you (or another contributor) can personally recommend; rather leave stuff out than include too much.*

Thanks again for contributing.
