# AGENTS.md

Shellhaven Studio is a Tauri v2 + Vue (mounted via Astro) IDE integrated with Shellhaven.

## Commands (run inside `devenv shell`)

- Format: `proj-fmt`
- Lint & check all: `proj-lint`
- Rust tests: `cargo test --workspace`
- Frontend typecheck / unused check: `npm run typecheck`, `npm run knip`

## Architecture Boundaries

- Astro static pages live in `src/pages/`; the Vue IDE app lives in `src/app/`.
- One feature = one folder in `src/app/features/<name>/` and `src-tauri/src/features/<name>/`.
- Frontend calls Tauri only through `src/platform/tauri/`. Backend `features/` must not depend on `app/commands/` or each other's internals.

## Code Style & Ceiling

- Prefer pure functions with side effects pushed to boundaries.
- Do NOT introduce FP/monad libraries (`fp-ts`, `Effect`, etc.) or extra abstractions unless explicitly requested.
- Rust is strict: no `unwrap()` or `panic!()` in library code; justify any `unsafe` block with a `// SAFETY:` comment. And `clippy` must pass with `-D warnings`.
- Follow `CONTRIBUTING.md`, `AI_POLICY.md`, and `docs/contributing/Labels.md`, `docs/contributing/Branches.md`, `docs/contributing/Changelog.md`, `docs/contributing/Commits.md`, `docs/ai/README.md`

## Permission Gates (Stop and Ask First)

Do not modify any of the following without explicit task permission:

- `.agents/**`, `.claude/**`, `AGENTS.md`, `CLAUDE.md`, `AI_POLICY.md`
- `src-tauri/src/features/agents/**`
- `.github/**`, `.devcontainer/**`, `devenv.nix`, `flake.nix`
- Adding dependencies to `Cargo.toml` or `package.json`
- Refactoring files outside the assigned task scope

## Dev Container Note

The dev container provides the Nix toolchain only, it does not install AI CLIs. Host-run agents edit mounted files but execute commands on the host unless the user installed the agent in the container themselves.

Please explain these and give tips on how to use agents in the dev container to your masters.
