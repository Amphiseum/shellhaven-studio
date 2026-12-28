# Roadmap

This is a document that changes a lot.

As its a roadmap.

Generally, changes are only in versions labeled as `planned`.
Changes in `in progress` versions can happen too however.

## Status Legend

🟢 Done
🟡 In Progress
🔵 Planned
⚪ Idea / Untimed

## v0.0.1 🟡

- [ ] Build a GUI that allows for text editing
- [ ] Add a file tree browser that'll change based on what repository you open it in
    - [ ] Can make files
    - [ ] Can make directories
- [ ] Set up a system for agents to work with `.agents/`, `.claude/`, and `AGENTS.md`
    - [ ] Install and create skills for various tools:
        - [ ] `rust`
        - [ ] `typescript`
        - [ ] `nushell`
        - [ ] `direnv`
        - [ ] `devenv`
        - [ ] `github actions`
        - [ ] `narancia`
        - [ ] `cargo`
        - [ ] `clippy`
        - [ ] `cargo deny`
        - [ ] `tokei`
        - [ ] `astro`
        - [ ] `vue`
        - [ ] `vue` with `astro`
        - [ ] `knip`
        - [ ] `rustfmt`
        - [ ] `nix`
        - [ ] `nix flake`
        - [ ] `npm`
        - [ ] `aigest`
        - [ ] `git hooks`
        - [ ] `ramdajs`
        - [ ] `prettier`
        - [ ] `tauri`

## v0.0.2 🔵

- [ ] Have a system for recognizing what programming language the file is in
    - [ ] Based on extensions
    - [ ] Based on shebangs
- [ ] Add icons in front of files (similar to in other IDEs)
    - [ ] Supporting at least 50 languages
    - [ ] Supporting common configuration files such as `package.json`, `knip.ts` and other common ones

## v0.0.3 🔵

- [ ] Make the GUI be able to be themeable
    - [ ] By default supporting various themes (Gruvbox, All 4 Catppuccins, + 5 other common ones (any))
    - [ ] Ability to modify this
- [ ] Add a syntax highlighting system for at least 20 languages

## v0.0.4 🔵

- [ ] Package as a Nix flake
- [ ] Make a spec for the settings for `settings.json`
    - [ ] Add the ability to link to the binaries for language servers per language in the `settings.json` spec
- [ ] Add a settings page that allows for configuring various aspects of the GUI
    - [ ] The settings page should be able to work as a `settings.json` file in a root of a repo for `./.shellhaven-studio/settings.json` similar to `vscode`.

## v0.0.5 🔵

- [ ] Add an LSP system for at least
    - [ ] `typescript`
    - [ ] `rust`

## v0.0.6 🔵

- [ ] Package as:
    - [ ] Pacstall
    - [ ] Guix Channel

...

## Parking Lot ⚪

- [ ] ...
