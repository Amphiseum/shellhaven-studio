# Labels

Every issue and PR should have at least one **`type:`** and one **`area:`** label. Add **`subarea:`** and **`lang:`** when work targets a specific IDE subsystem or programming language.

All GitHub labels follow the format `<category>: <name>` (e.g. `type: bug`, `area: tauri`, `subarea: lsp`, `lang: rust`).

## Type

What kind of work the issue or PR represents.

| Label            | Meaning                                                   |
| :--------------- | :-------------------------------------------------------- |
| `type: bug`      | Broken behavior or regression                             |
| `type: feature`  | New functionality                                         |
| `type: refactor` | Internal cleanup or restructuring with no behavior change |
| `type: perf`     | Performance or memory optimization                        |
| `type: security` | Vulnerability, sandboxing, or permission hardening        |
| `type: docs`     | Documentation changes                                     |
| `type: chore`    | Tooling, deps, Nix, CI, or repo maintenance               |
| `type: epic`     | Parent tracking issue that groups multiple sub-issues     |

## Area

Which broad architectural layer of the repo is affected.

| Label                | Scope                                                |
| :------------------- | :--------------------------------------------------- |
| `area: frontend`     | Astro, Vue, TypeScript UI (`src/`)                   |
| `area: tauri`        | Rust backend, system access, and IPC (`src-tauri/`)  |
| `area: shellhaven`   | `shellhaven.mire` parsing, containers, and CLI hooks |
| `area: nix`          | `devenv`, `flake.nix`, `nix/`                        |
| `area: packaging`    | Nix flake package, Pacstall, Guix, Tauri bundles     |
| `area: devcontainer` | `.devcontainer/` and VS Code sync scripts            |
| `area: ai`           | `.agents/`, `AGENTS.md`, `AI_POLICY.md`              |
| `area: ci`           | `.github/` workflows and automated checks            |

## Subarea

Specific IDE subsystems. Combine with `area:` to pinpoint where the work lives (for example, `area: tauri` + `subarea: lsp` for backend process spawning, or `area: frontend` + `subarea: lsp` for diagnostics UI).

| Label                | Subsystem                                                               |
| :------------------- | :---------------------------------------------------------------------- |
| `subarea: editor`    | Text buffer, cursors, search/replace, tabs, splits                      |
| `subarea: file-tree` | File explorer, file/directory CRUD, icons, file watching                |
| `subarea: lsp`       | Language Server Protocol client, completions, diagnostics, go-to-def    |
| `subarea: debugger`  | Debug Adapter Protocol (DAP), breakpoints, call stack, variable watches |
| `subarea: syntax`    | Language detection (extensions/shebangs), Tree-sitter, highlighting     |
| `subarea: formatter` | Formatter wiring, format-on-save, range formatting                      |
| `subarea: linter`    | Linter execution and inline diagnostic reporting                        |
| `subarea: settings`  | `.shellhaven-studio/settings.json` schema, layering, and Settings GUI   |
| `subarea: themes`    | Theme engine, built-in themes (Gruvbox, Catppuccin, etc.), icon packs   |
| `subarea: keybinds`  | Keybinding engine, context scoping, presets (VS Code, Vim, Emacs)       |
| `subarea: terminal`  | Integrated terminal, PTY handling, Shellhaven container attachment      |
| `subarea: tasks`     | Shellhaven `scripts` discovery and task runner                          |
| `subarea: git`       | Git status, diffs, staging, commits, forge integrations                 |
| `subarea: agents`    | In-IDE AI agent integration (`src-tauri/src/features/agents/`)          |

## Language (`lang:`)

Optional. Add when an LSP, debugger, syntax grammar, formatter, or icon issue is specific to a language. Create new `lang:` labels on demand rather than pre-creating dozens of unused ones.

Starter set:

- `lang: rust`
- `lang: typescript`
- `lang: nix`
- `lang: mire`
- `lang: nushell`

## Status

Lifecycle state of an issue or PR.

| Label                  | Meaning                                       |
| :--------------------- | :-------------------------------------------- |
| `status: needs-triage` | New issue not yet reviewed by a maintainer    |
| `status: ready`        | Scoped and ready to be picked up              |
| `status: in-progress`  | Actively being worked on                      |
| `status: blocked`      | Waiting on another issue, PR, or upstream fix |
| `status: needs-info`   | Waiting on reproduction steps or details      |
| `status: wontfix`      | Out of scope or intentionally not planned     |
| `status: duplicate`    | Already tracked in another issue              |

## Meta / Flags

Review gates, release notes, and contributor signals.

| Label                    | Meaning                                                  |
| :----------------------- | :------------------------------------------------------- |
| `meta: protected-path`   | Touches a protected path; requires dedicated review      |
| `meta: ai-assisted`      | Substantially assisted by an AI coding tool              |
| `meta: good-first-issue` | Small, self-contained task suitable for new contributors |
| `meta: breaking-change`  | Breaks existing config, settings schema, or IPC contract |
| `meta: skip-changelog`   | Internal/trivial PR that does not need a changelog entry |

## Using Sub-Issues & Epics

For multi-part features like LSP or debugger support, create a parent tracking issue and attach GitHub sub-issues under it:

- **Parent issue:** `type: epic` + `subarea: lsp` - _"v0.0.5: LSP Client Support"_
    - **Sub-issue 1:** `type: feature` + `area: tauri` + `subarea: lsp` - _"Spawn and manage LSP stdio processes"_
    - **Sub-issue 2:** `type: feature` + `area: frontend` + `subarea: lsp` - _"Render inline diagnostics and hover popups"_
    - **Sub-issue 3:** `type: feature` + `area: tauri` + `subarea: lsp` + `lang: rust` - _"Wire `rust-analyzer` via settings.json"_
    - **Sub-issue 4:** `type: feature` + `area: tauri` + `subarea: lsp` + `lang: typescript` - _"Wire `typescript-language-server` via settings.json"_
