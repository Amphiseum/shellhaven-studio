# AI Tooling Guide

How AI coding assistants fit into `shellhaven-studio`.

- **Policy & ownership**: [`AI_POLICY.md`](../../AI_POLICY.md)
- **Repository rules for agents**: [`AGENTS.md`](../../AGENTS.md) (`CLAUDE.md` imports this)
- **Shared skills**: [`.agents/README.md`](../../.agents/README.md)

## Bring Your Own Agent (Dev Container)

The dev container only installs the Nix toolchain.

Does not handle anything for agent integration.

### Editor Extensions (Copilot, Cursor, etc.)

Connect VS Code / Cursor to the dev container as usual. Extensions run inside the container extension host and automatically see the `devenv` toolchain.

### Host-Run CLIs (Claude Code, Codex, Gemini CLI)

You can run your CLI on the host against the repo directory:

- **File edits**: Work directly on the mounted workspace.
- **Running commands**: Host-run agents execute on your host OS, not inside the container. Run repo checks inside the container so they use the pinned Nix tools:

```bash
docker compose -f .devcontainer/docker-compose.yml exec dev devenv shell -- proj-lint
```

**Never commit personal agent setups** (local installers, `~/.claude` files, or custom container overrides). Keep personal overrides outside Git.

## Working With Shared Skills

Shared, tool-agnostic skills live in `.agents/skills/<prefix>-<name>/SKILL.md`:

- `repo-*` — codebase workflows and architecture rules
- `tools-*` — language, framework, and toolchain rules

Cursor and Codex pick up `.agents/skills/` directly. For Claude Code, run:

```bash
sync-agent-links
```

This maintains relative symlinks from `.claude/skills/` to `.agents/skills/`.
