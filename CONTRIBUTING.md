# Contributing

Thank you for considering contributing to Shellhaven Studio.

## Quick Rules

- One concern per PR
- Avoid modifying too many unrelated files per commit and PR
- Keep code direct and bounded
    - Prefer functions with **less** side effects (do not overcommit to this, please)
- AI usage is governed by [`AI_POLICY.md`](./AI_POLICY.md), please follow it

## Detailed Guides:

- [Contributing Index](docs/contributing/README.md)
- [Branching](docs/contributing/Branches.md)
- [Commits](docs/contributing/Commits.md)
- [Issues](docs/contributing/Issues.md)
- [Pull Requests](docs/contributing/PRs.md)
- [Labels](docs/contributing/LABELS.md)
- [Architecture Overview](docs/architecture/README.md)

## Protected Paths

Changes to the following paths require an explicit, dedicated PR and detailed maintainer review:

- `.agents/**`, `.claude/**`, `AGENTS.md`, `CLAUDE.md`, `AI_POLICY.md`
- `src-tauri/src/features/agents/**`
- `.github/**`, `.devcontainer/**`, `devenv.nix`, `flake.nix`
- `Cargo.toml`, `package.json`, `deny.toml` (unless for dependencies)

For the sake of simplicity, when adding dependencies, make it clear.

It is preferred to avoid adding dependencies.

## Dev Environment

To begin to contribute, you should begin by setting up the dev environment.

### Linux & MacOS (Recommended)

Install Nix:

Multi-user:

```BASH
curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install | sh -s -- --daemon
```

Single-user:

```BASH
curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install | sh -s -- --no-daemon
```

After installation, declaratively install `devenv` and `direnv` for nix.

If you do not want to figure this out, you can install imperatively as follows:

```BASH
nix profile install nixpkgs#devenv nixpkgs#direnv
```

Afterwards, from the root of this repo run:

```BASH
direnv allow
```

Now, you can open `VSCode` via:

```BASH
code .
```

For now, no other IDE is directly supported for docs nor plugin setup and tooling symlinks.

However, feel free to open a PR.

### Windows

You can pick and choose between the Dev Container or using NixOS-WSL.

#### Dev Container (Easier)

TO-DO

#### WSL2 with NixOS

TO-DO
