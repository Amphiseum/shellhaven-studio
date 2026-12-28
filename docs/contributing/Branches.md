# Branching

`main` is always kept buildable and green. All work happens on short-lived branches.

## Naming

Format: `<type>/<short-kebab-topic>`

| Prefix      | Use for                                      | Example                    |
| :---------- | :------------------------------------------- | :------------------------- |
| `feat/`     | New feature or user-facing capability        | `feat/terminal-pane`       |
| `fix/`      | Bug fix                                      | `fix/tauri-ipc-timeout`    |
| `refactor/` | Internal cleanup with no behavior change     | `refactor/settings-loader` |
| `docs/`     | Documentation only                           | `docs/contributing-guides` |
| `chore/`    | Tooling, Nix, deps, config, repo maintenance | `chore/bump-tauri`         |
| `dev/`      | Relating to dev environment                  | `dev/devenv-to-flake`      |

## Rules

- Branch from an up-to-date `main`.
- Keep one concern per branch.
- Rebase on or merge `main` before final review if conflicts appear.
- Delete branches after merge.
