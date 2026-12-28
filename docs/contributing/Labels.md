# Labels

Keep labels minimal. Every issue and PR should have at least one **Type** and one **Area** label.

They'll be seen as standard GitHub labels.

Named: `type/area/status: subtopic`, for example: `type: bug`, `area: ai`.

## Type

| Label      | Meaning                                 |
| :--------- | :-------------------------------------- |
| `bug`      | Broken behavior or regression           |
| `feature`  | New functionality                       |
| `refactor` | Cleanup or structural improvement       |
| `docs`     | Documentation changes                   |
| `chore`    | Tooling, deps, Nix, or repo maintenance |

## Area

| Label          | Scope                                     |
| :------------- | :---------------------------------------- |
| `frontend`     | Astro, Vue, TypeScript (`src/`)           |
| `tauri`        | Rust backend and IPC (`src-tauri/`)       |
| `nix`          | `devenv`, `flake.nix`, `nix/`             |
| `devcontainer` | `.devcontainer/` and VS Code sync scripts |
| `ai`           | `.agents/`, `AGENTS.md`, `AI_POLICY.md`   |

## Status

| Label              | Meaning                                                  |
| :----------------- | :------------------------------------------------------- |
| `needs-triage`     | New issue not yet reviewed by a maintainer               |
| `blocked`          | Waiting on another issue, PR, or upstream fix            |
| `protected-path`   | Touches a protected path; requires dedicated review      |
| `ai-assisted`      | Substantially assisted by an AI coding tool              |
| `good-first-issue` | Small, self-contained task suitable for new contributors |
