# `.agents/`

Shared, tool-agnostic skills for contributors who choose to use AI assistants.

- `skills/<prefix>-<name>/SKILL.md` — flat, namespaced skills (`tools-*` for language/tool usage, `repo-*` for codebase workflows).
- Cursor and Codex discover `.agents/skills/` natively.
- For Claude Code, run `sync-agent-links` (calls `scripts/agents/sync-claude-links.nu`) to maintain relative per-skill symlinks in `.claude/skills/`.
- Keep personal agents/prompts in your own user directory (`~/.agents/`, `~/.claude/`, etc.), never committed here.
