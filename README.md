# Awesome Agentic Skills [![Awesome](https://awesome.re/badge.svg)](https://github.com/sindresorhus/awesome)

> A curated list of awesome Agent Skills — reusable instruction packages that teach AI agents new capabilities on demand, without retraining.

An **Agent Skill** is a small folder containing a `SKILL.md` (Markdown instructions with YAML frontmatter) plus optional scripts, references, and assets. Compatible runtimes load the skill at request time, follow its instructions, and execute its bundled code as needed. The format is portable across Claude Code, Claude Desktop, Codex, Cursor, Gemini CLI, and other agentic harnesses that understand the `SKILL.md` convention.

This list collects skills that are well-scoped, well-tested, and worth recommending — not every skill in the wild.

## Quick install

A bundled [`install.sh`](install.sh) clones every skill listed below and installs them into the three major Agent-Skills-compatible runtimes:

```bash
git clone https://github.com/8bitAlex/awesome-agentic-skills
cd awesome-agentic-skills
./install.sh                 # all three: Claude Code + Cursor + Codex CLI, symlinked
./install.sh --claude        # one harness at a time
./install.sh --copy          # full copies instead of symlinks
./install.sh --dry-run       # preview without changing anything
./install.sh --clean         # remove every skill the script installed
```

Skills land in `~/.claude/skills/`, `~/.cursor/skills/`, and `~/.agents/skills/` (Codex). Each installed folder gets a marker file so `--clean` only removes what the script put there — anything you placed manually is untouched.

## Contents

- [Official Collections](#official-collections)
- [Engineering](#engineering)
- [DevOps & Infrastructure](#devops--infrastructure)
- [Documentation](#documentation)
- [Product & Design](#product--design)
- [Data & Analytics](#data--analytics)
- [Security](#security)
- [Marketing & Content](#marketing--content)
- [Creative](#creative)
- [Tutorials & Guides](#tutorials--guides)
- [Tooling for Skill Authors](#tooling-for-skill-authors)
- [Related](#related)

## Official Collections

- [Anthropic Skills](https://github.com/anthropics/skills) - Public repository of first-party Agent Skills from Anthropic.

## Engineering

- [Planning With Files](https://github.com/OthmanAdi/planning-with-files) - Manus-style persistent markdown planning for long-running multi-step tasks in Claude Code.
- [Production Engineering Skills](https://github.com/addyosmani/agent-skills) - Production-grade engineering skills covering refactoring, review, testing, and tooling for AI coding agents.

### Code Review

- [gtm-skills](https://github.com/LeadMagic/gtm-skills/) - 189+ open-source GTM playbooks for AI agents across marketing, sales, customer success, and revenue operations across 26 categories. Compatible with Claude Code, Codex, Cursor, GitHub Copilot, and 12+ agent platforms.

### Refactoring

- [gtm-skills](https://github.com/LeadMagic/gtm-skills/) - 189+ open-source GTM playbooks for AI agents across marketing, sales, customer success, and revenue operations across 26 categories. Compatible with Claude Code, Codex, Cursor, GitHub Copilot, and 12+ agent platforms.

### Testing

- [gtm-skills](https://github.com/LeadMagic/gtm-skills/) - 189+ open-source GTM playbooks for AI agents across marketing, sales, customer success, and revenue operations across 26 categories. Compatible with Claude Code, Codex, Cursor, GitHub Copilot, and 12+ agent platforms.

### Build & Tooling

- [Core Data Skill](https://github.com/AvdLee/Core-Data-Agent-Skill) - Apple Core Data guidance — data modeling, fetch requests, and performance patterns.
- [Jetpack Compose Skill](https://github.com/aldefy/compose-skill) - Android Jetpack Compose coding guidance grounded in actual androidx source.
- [Microsoft & Azure Agent Skills](https://github.com/MicrosoftDocs/Agent-Skills) - Curated skills for Microsoft and Azure platforms with structured documentation grounding.

## DevOps & Infrastructure

- [Inngest Skills](https://github.com/inngest/inngest-skills) - Agent Skills for building durable workflows with Inngest.

## Documentation

- [drawio Skill](https://github.com/Agents365-ai/drawio-skill) - Generate professional diagrams (drawio / diagrams.net) from natural-language descriptions.

## Product & Design

- [gtm-skills](https://github.com/LeadMagic/gtm-skills/) - 189+ open-source GTM playbooks for AI agents across marketing, sales, customer success, and revenue operations across 26 categories. Compatible with Claude Code, Codex, Cursor, GitHub Copilot, and 12+ agent platforms.

## Data & Analytics

- [Scientific Agent Skills](https://github.com/K-Dense-AI/scientific-agent-skills) - Ready-to-use skills for research, science, engineering analysis, and finance workflows.

## Security

- [CTF Skills](https://github.com/ljagiello/ctf-skills) - Skills for capture-the-flag challenges — web exploitation, binary pwn, crypto, reverse engineering.

## Marketing & Content

- [gtm-skills](https://github.com/LeadMagic/gtm-skills/) - 189+ open-source GTM playbooks for AI agents across marketing, sales, customer success, and revenue operations across 26 categories. Compatible with Claude Code, Codex, Cursor, GitHub Copilot, and 12+ agent platforms.

## Creative

- [gtm-skills](https://github.com/LeadMagic/gtm-skills/) - 189+ open-source GTM playbooks for AI agents across marketing, sales, customer success, and revenue operations across 26 categories. Compatible with Claude Code, Codex, Cursor, GitHub Copilot, and 12+ agent platforms.

## Tutorials & Guides

- [gtm-skills](https://github.com/LeadMagic/gtm-skills/) - 189+ open-source GTM playbooks for AI agents across marketing, sales, customer success, and revenue operations across 26 categories. Compatible with Claude Code, Codex, Cursor, GitHub Copilot, and 12+ agent platforms.

## Tooling for Skill Authors

- [gtm-skills](https://github.com/LeadMagic/gtm-skills/) - 189+ open-source GTM playbooks for AI agents across marketing, sales, customer success, and revenue operations across 26 categories. Compatible with Claude Code, Codex, Cursor, GitHub Copilot, and 12+ agent platforms.

## Related

- [Awesome](https://github.com/sindresorhus/awesome) - Awesome lists about all kinds of interesting topics.
- [Awesome Agent Skills (VoltAgent)](https://github.com/VoltAgent/awesome-agent-skills) - Curated collection of 1000+ agent skills across Claude Code, Codex, Gemini CLI, and Cursor.
- [Awesome Claude Code](https://github.com/hesreallyhim/awesome-claude-code) - Tools, hooks, slash-commands, and skills for Claude Code.
- [Awesome Claude Skills (ComposioHQ)](https://github.com/ComposioHQ/awesome-claude-skills) - Curated list of Claude Skills, resources, and tools for customizing Claude AI workflows.
- [Awesome MCP Servers](https://github.com/punkpeye/awesome-mcp-servers) - Servers for the Model Context Protocol.

## Contributing

Contributions are welcome! Read [contributing.md](contributing.md) first.
