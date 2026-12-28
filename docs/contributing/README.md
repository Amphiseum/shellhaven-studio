# Contributing Guide

Detailed rules for working in `shellhaven-studio`. Read the root [`CONTRIBUTING.md`](../../CONTRIBUTING.md) first for environment setup and protected paths.

## Guides

- [Branches](Branches.md) — branch naming and lifecycle
- [Commits](Commits.md) — commit message format and scope
- [Issues](Issues.md) — filing bugs, features, and tasks
- [Labels](Labels.md) — issue and PR label definitions
- [Pull Requests](PRs.md) — PR checklist, review, and AI disclosure

## Before Opening a PR

Run inside `devenv shell`:

```bash
proj-fmt
proj-lint
cargo test --workspace
```
