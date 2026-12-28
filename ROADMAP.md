# Roadmap

This is a living document tracking milestones for **Shellhaven Studio**.

Generally, changes happen in `Planned` versions.
`In Progress` can be too, but usually not.

## Status Legend

🟢 Done
🟡 In Progress
🔵 Planned
⚪ Idea / Untimed

---

## v0.0.1 - Foundation, Editor Shell & Agent Tooling 🟡

Goal: A bootable Tauri v2 + Astro + Vue desktop shell that can open a folder, browse/create files, and edit/save text, backed by working CI and AI contributor skills.

### App & Repo Setup (`area: frontend`, `area: tauri`, `area: ci`)

- [ ] Wire up Astro + Vue + `@tauri-apps/api` in `package.json` (`npm run dev`, `npm run build`) and align `src-tauri/tauri.conf.json` (`frontendDist`, bundle identifier `com.amphiseum.shellhaven-studio`)
- [ ] Lock in editor core choice (CodeMirror 6 vs. Monaco vs. custom core) and document the decision in `docs/architecture/README.md`
- [ ] Implement the core feature registry (`src/app/AppRoot.vue`, `src/app/registry.ts`, feature `manifest.ts` contract) and typed IPC wrapper (`src/platform/tauri/`)
- [ ] Fix scaffold metadata (`src-tauri/Cargo.toml` swapped `license`/`repository`, case-sensitive `Labels.md` links, populate `SECURITY.md`)
- [ ] Add GitHub Actions CI running `proj-lint`, `cargo test --workspace`, and `npm run format:check`
- [ ] Create and set up the labels in the GitHub repository per documentation

### Core Editor & File Tree (`subarea: editor`, `subarea: file-tree`)

- [ ] Build a GUI text editor view
    - [ ] Account for open file
    - [ ] Saving
    - [ ] Save as
    - [ ] undo/redo
- [ ] Add a file tree browser rooted at the opened directory
    - [ ] Open directory dialog & CLI path launch (`shellhaven-studio <path>`)
    - [ ] Create new files
    - [ ] Create new directories
    - [ ] Rename and delete files/directories (with confirmation)
    - [ ] Preserve expanded folder state on refresh

### Agent Infra for this Repo (`area: ai`)

- [x] Set up `.agents/`, `.claude/` symlink sync (`sync-agents`), `AGENTS.md`
- [x] Pull baseline Nix, `devenv`, and Tauri skills via `amphiskills` (`devenv/skills.nix`)
- [ ] Install or author remaining tool/repo skills:
    - [ ] `rust`, `cargo`, `clippy`, `cargo deny`, `rustfmt`
    - [ ] `typescript`, `npm`, `prettier`, `knip`, `ramdajs`
    - [ ] `astro`, `vue`, `vue` with `astro`
    - [ ] `nushell`, `direnv`, `git hooks`, `github actions`
    - [ ] `narancia`, `tokei`, `aigest`
    - [ ] Repo workflow skills (architecture boundaries, adding a feature module, IPC contracts)

---

## v0.0.2 - Multi-File Editing 🔵

Goal: Make daily editing comfortable across real multi-file repositories.

### Editor Ergonomics (`subarea: editor`, `subarea: file-tree`)

- [ ] Multi-file tabs (open, close, reorder, dirty dots, close-others)
- [ ] Split editor panes (horizontal & vertical)
- [ ] Line numbers, word wrap toggle, whitespace/indentation indicators (respecting `.editorconfig`)
- [ ] In-file find & replace (literal + regex)
- [ ] Workspace-wide file search & text search (ripgrep-backed in Rust)
- [ ] Live filesystem watcher (`notify` crate) to sync external file changes into the file tree and open buffers

---

## v0.0.3 - Language Detection & Icons 🔵

Goal: Make it prettier.

### Language Detection & Icons (`subarea: syntax`, `subarea: file-tree`)

- [ ] Build a language detection system
    - [ ] Detect by file extension and exact filename
    - [ ] Detect by shebang headers (`#!/usr/bin/env nu` for example)
        - [ ] See if it matches the extension's expectation per language
            - [ ] If it doesn't, give an error
    - [ ] Allow manual language override per open file buffer
        - [ ] Have a way to remember this choice
- [ ] Add file & folder icons in the file tree and tabs
    - [ ] Support at least 50 programming/markup languages
    - [ ] Support common config files (`package.json`, `knip.ts`, `Cargo.toml`, `flake.nix`, `devenv.nix`, `shellhaven.mire`, `.editorconfig`, etc.)

---

## v0.0.4 - Themes, Syntax Highlighting & Layout Customization 🔵

Goal: Visual polish, Tree-sitter highlighting (Language Support Tier 6), and flexible panel layout.

### Theme Engine (`subarea: themes`)

- [ ] Build a CSS-variable / token-based theme engine for both UI chrome and syntax tokens
- [ ] Ship built-in themes:
    - [ ] Gruvbox (Dark & Light)
    - [ ] Catppuccin (Latte, Frappé, Macchiato, Mocha)
    - [ ] 5+ additional standard themes (Tokyo Night, Nord, One Dark, Dracula, Rosé Pine)
    - [ ] More if you want, please use more, we like themes
- [ ] Support user theme overrides and custom theme files

### Syntax Highlighting (`subarea: syntax`)

- [ ] Integrate Tree-sitter grammar pipeline
- [ ] Ship syntax highlighting for at least 50 languages
    - [ ] Rust
    - [ ] TypeScript
    - [ ] JavaScript
    - [ ] Vue
    - [ ] Astro
    - [ ] Nix
    - [ ] Nushell
    - [ ] TOML
    - [ ] JSON
    - [ ] YAML
    - [ ] Markdown
    - [ ] OCaml
    - [ ] Gleam
    - [ ] Go
    - [ ] Python
    - [ ] C++
    - [ ] BASH
    - [ ] ZSH
    - [ ] Fish
    - [ ] Elvish
    - [ ] HTML
    - [ ] CSS
    - [ ] Less
    - [ ] Mire
    - [ ] Haskell
    - [ ] Idris
    - [ ] Common Lisp
    - [ ] Racket
    - [ ] Clojure
    - [ ] CoffeeScript
    - [ ] PureScript
    - [ ] Kotlin
    - [ ] Java
    - [ ] C
    - [ ] Odin
    - [ ] Zig
    - [ ] Scala

### Workspace Layout & Command Palette (`subarea: editor`)

- [ ] Command palette exposing every registered feature action by name
- [ ] Dockable/movable panels from the start (file explorer left/right, bottom/top panel slots, collapsible panes)
- [ ] Status bar displaying active file language, encoding, cursor position, and theme

---

## v0.0.5 - Layered Settings, Keybinds & Nix Packaging 🔵

Goal: Make the IDE configurable via files and GUI, wire up feature toggles, and produce a real Nix package.

### Settings System (`subarea: settings`)

- [ ] Finalize JSON schema for `settings.json` (versioned schema, validation, defaults)
    - [ ] Layered precedence: built-in defaults -> user global config -> workspace `./.shellhaven-studio/settings.json`
    - [ ] Feature-module enable/disable toggles wired into `src/app/registry.ts`
    - [ ] Per-language binary paths for LSPs, formatters, and linters (supporting direct `/nix/store/...` paths without VS Code's symlink issues)
- [ ] Build the Settings GUI page that reads, validates, and writes `settings.json` (referencing VS Code's UX for common editor settings)
- [ ] Note: Design the internal settings model around JSON
    - [ ] so `.amphiseum/settings.mire` can drop in cleanly (since Mire compiles to JSON)
    - [ ] Also to note, if able to, please contribute to the `mire` TypeScript SDK

### Keybind Engine (`subarea: keybinds`)

- [ ] Context-scoped keybinding engine (`editor`, `terminal`, `file-tree`, `global`, `modal`)
    - [ ] `modal` does not need to yet support `vim`, `emacs`, or `helix`
    - [ ] `terminal` does not yet need to exist, just be a keybind
- [ ] User-editable keybind config + discoverability in the command palette
- [ ] Built-in presets: VS Code (default)
    - [ ] Rest will come later

### Packaging (`area: nix`, `area: packaging`)

- [ ] Replace placeholder `flake.nix` (`pkgs.hello`) with a real reproducible Nix package for Shellhaven Studio (`x86_64-linux`, `aarch64-linux`, `aarch64-darwin`)
- [ ] Add NixOS / Home Manager / `amphipkgs` packaging metadata

---

## v0.0.6 - LSP Client, Formatting & Linting 🔵

Goal: Full IDE intelligence (Language Support Tier 3) driven by user-configured or Nix store binaries.

### Language Server Protocol (`subarea: lsp`)

- [ ] Rust LSP client manager in `src-tauri/src/features/lsp/` (spawn/restart/shutdown stdio servers, JSON-RPC framing, workspace lifecycle)
- [ ] Editor UI features:
    - [ ] Autocomplete & signature help
    - [ ] Inline diagnostics (errors/warnings/hints) + Problems panel
    - [ ] Hover documentation
    - [ ] Go-to-definition, go-to-references, and symbol outline
    - [ ] Rename symbol & quick-fix code actions
- [ ] First-class verified configs for:
    - [ ] `rust` (`rust-analyzer`)
    - [ ] `typescript` (`typescript-language-server`)
    - [ ] `nix` (`nixd`, and `nil`)

### Formatters & Linters (`subarea: formatter`, `subarea: linter`)

- [ ] Wire external formatters via `settings.json` (format document, range formatting, format-on-save preserving cursor position)
- [ ] Wire external linters (e.g., `clippy`, `eslint`, `tombi`, `typos`) into the unified Diagnostics panel
- [ ] Support `prettier` formatting and language specific formatters for any, long as given a binary

---

## v0.0.7 - Integrated Terminal 🔵

### Integrated Terminal (`subarea: terminal`)

- [ ] PTY backend in Rust (`portable-pty` or similar) + xterm frontend
- [ ] Multiple tabs and splits
- [ ] Configurable default shell:
    - [ ] Bash
    - [ ] Zsh
    - [ ] Fish
    - [ ] Nushell
    - [ ] Elvish
- [ ] Dockable position (bottom / top / right) + keybind toggles

---

## v0.0.8 - Packaging & Releases 🔵

### Packaging (`area: packaging`, `area: ci`)

- [ ] Package for Pacstall
- [ ] Package for Guix Channel
- [ ] Automated release builds for Tauri bundles (`.AppImage`, `.deb`, `.rpm`, `.dmg`, `.msi`)
- [ ] Finish Windows dev setup docs in `CONTRIBUTING.md` (Dev Container & WSL2 NixOS)

---

## v0.0.9 - Basic Git Integration 🔵

### Git (`subarea: git`)

- [ ] Git status in file tree and editor gutter (added / modified / deleted)
- [ ] Source control panel
    - [ ] Diff viewer
    - [ ] Stage / unstage files and hunks
    - [ ] Commit UI
    - [ ] Branch switcher
- [ ] Basic clone, fetch, pull, push

---

## v0.0.10 - Editor Polish 🔵

### Editor (`subarea: editor`)

- [ ] Multi-cursor editing (as in VSCode)
- [ ] Code folding (Tree-sitter + indent fallback)
    - [ ] Supports at least:
        - [ ] TypeScript
        - [ ] Rust
        - [ ] JavaScript
        - [ ] Python
        - [ ] Java
        - [ ] Kotlin
- [ ] Bracket matching & auto-closing pairs
- [ ] Breadcrumbs (file path + current symbol)
- [ ] Toggleable minimap

---

## v0.0.11 - More Language Tooling Presets 🔵

### LSP, Formatters & Linters (`subarea: lsp`, `subarea: formatter`, `subarea: linter`)

- [ ] UI for LSP status, logs, and manual server restart
- [ ] Verified default configs in `settings.json` for more languages (binary path still comes from user / Nix, Shellhaven Devbox TBA after `0.1.0`):
    - [ ] Go, Python, C, C++
    - [ ] OCaml, Gleam, Haskell
    - [ ] Nushell, Bash
    - [ ] Vue, Astro, HTML, CSS, JSON, TOML, YAML

---

## v0.0.11 - Debugger (DAP) 🔵

### Debugger (`subarea: debugger`)

- [ ] Rust DAP client in `src-tauri/src/features/debugger/`
- [ ] Configure debug adapter binaries in `settings.json`
- [ ] Gutter breakpoints & conditional breakpoints
- [ ] Debug panel (call stack, locals / watch, step over/into/out, debug console)
- [ ] First working adapters:
    - [ ] Rust (`codelldb` / `gdb`)
    - [ ] TypeScript / Node

---

## v0.0.12 - Task Runner 🔵

### Tasks (`subarea: tasks`)

- [ ] Local task config in `.shellhaven-studio/tasks.json`
- [ ] Run tasks from command palette in integrated terminal
- [ ] Basic error link parsing (click error in output -> jump to file/line)

---

## v0.0.13 - Workspaces & Sessions 🔵

### Workspace State (`subarea: editor`, `subarea: file-tree`)

- [ ] Recent projects list & quick switcher
- [ ] Persist open tabs, splits, cursor positions, and panel layout per repo
- [ ] Multi-root workspace support

---

## v0.0.14 - Deeper Git Tools 🔵

### Git (`subarea: git`)

- [ ] Side-by-side and inline diff editor
- [ ] Merge conflict UI (accept current / incoming / both)
- [ ] Inline git blame & per-file commit history

---

## v0.0.15 - Hardening & Docs 🔵

### Perf, Security & Docs (`type: perf`, `type: security`, `type: docs`)

- [ ] Large file handling (don't freeze on giant files / lockfiles)
- [ ] Replace `csp: null` in `src-tauri/tauri.conf.json` and audit Tauri capabilities
- [ ] Startup time & memory profiling
- [ ] Write actual user docs in `src/pages/docs/`

---

## v0.1.0 - Standalone Alpha 🔵

First real alpha. Usable daily as a standalone, Nix-friendly IDE without needing Shellhaven yet.

- [ ] Lock down v1 of `settings.json`
- [ ] Ship working alpha builds across Nix flake, Pacstall, Guix, and Tauri bundles
- [ ] Package in `nixpkgs` and `amphipkgs`

---

## v0.2.0 - `shellhaven.mire` Integration 🔵

Shellhaven integration starts here.

### Shellhaven Core (`area: shellhaven`)

- [ ] Detect and parse `shellhaven.mire` (and auto-imported `shellhaven/` dir)
- [ ] Pull pinned languages, LSPs, formatters, linters, and debuggers from Shellhaven / `amphipkgs`
- [ ] Graceful fallback for normal repos without `shellhaven.mire`

---

## Parking Lot ⚪

Ideas intentionally deferred until core milestones stabilize:

- [ ] Browser-first / thin-client web edition for zero-install Amphiseum Cloud workspaces
- [ ] Third-party extension & theme marketplace (curated first-party only for v1)
- [ ] Real-time collaborative editing (CRDT / multiplayer sessions)
- [ ] Direct `yndrium` local microservice container dashboard inside Studio
- [ ] Custom Rust/GPU-accelerated editor core if webview editor limits are hit
