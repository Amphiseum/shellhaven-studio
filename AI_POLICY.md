# AI Policy

Shellhaven Studio is a human-led codebase.
Team members and contributors are free to use AI coding assistants, but the repository is designed for human readability.

## Core Principles

1. **Human ownership**: You are responsible for every line in your PR. Do not submit AI-generated code you have not read, understood, and tested.
2. **Follow all contributor rules**: AI-assisted work follows the exact same [Contributing](CONTRIBUTING.md), issue, PR, branching, commit, and [labeling](docs/contributing/LABELS.md) rules as manual work.
3. **Bounded scope & explicit permission**: Agents must not modify files outside the assigned task scope. Modifying any protected path (`.agents/`, `.claude/`, `AGENTS.md`, `CLAUDE.md`, `AI_POLICY.md`, `.github/`, `src-tauri/src/features/agents/`, lockfiles, or dependency manifests) requires explicit task permission and a dedicated PR.
4. **No unapproved dependencies or over-engineering**: Do not let an agent add crates, npm packages, or heavy abstractions (like new monad/effect frameworks, libraries, unused util functions, dead code of any kind) unless the issue explicitly calls for them.
5. **Disclosure**: Note substantial AI assistance in the PR description (checkbox or short note) so reviewers know where to look closely, this is for both you and us.

## Dev Environment & Bring-Your-Own-Agent

The repository commits agent-agnostic rules (`AGENTS.md`, `.agents/skills/`). It does **not** install or manage specific AI CLIs inside `.devcontainer/` or `devenv.nix`.

- **Editor extensions (Copilot, Cursor, etc...)**: Run inside the devcontainer extension host automatically when connected.
- **Host CLIs (Claude Code, Gemini CLI, Codex, etc.):** Run on the host against the mounted workspace, or install them yourself locally/in a personal container override (details on this will be provided later). Do not commit personal agent configs or agent installers to shared container files, it will pollute our codebase far too much.
