# Changelog Guide

`CHANGELOG.md` in the repository root is a human-readable record of notable changes for users and contributors. It is **not** a raw dump of `git log`.

## When to Add an Entry

Add an entry under `## [Unreleased]` in your PR when the change affects users or contributors:

- New features, settings, themes, languages, or packaging targets
- Bug fixes, crash fixes, or visible behavior changes
- Breaking changes to `settings.json`, keybinds, or IPC contracts
- Security fixes or permission changes

**Skip the changelog** (and apply `meta: skip-changelog` on the PR) for:

- Typo fixes, comment edits, or formatting-only PRs
- Internal refactors with no observable behavior change
- Minor CI, test-only, or internal doc tweaks

## Categories

Place each entry under the matching heading inside `## [Unreleased]`:

| Heading      | Use for                                            |
| :----------- | :------------------------------------------------- |
| `Added`      | New features, languages, themes, or capabilities   |
| `Changed`    | Changes to existing functionality or defaults      |
| `Deprecated` | Features scheduled for removal in a future release |
| `Removed`    | Features or options that were removed              |
| `Fixed`      | Bug fixes                                          |
| `Security`   | Vulnerability fixes or security hardening          |

## Writing Good Entries

- Write for a **user**, not a diff reviewer - state _what changed for them_, not which internal function was renamed.
- Start with a capitalized verb or noun phrase, end with a period.
- Link the PR or issue number at the end when available (`(#42)`).
- Prefix breaking changes with `**Breaking:**`.
- Keep each entry to one concise line.

**Good:**

```markdown
### Added

- File tree browser with create-file and create-directory actions (#14).
- **Breaking:** Move workspace settings to `.shellhaven-studio/settings.json` (#31).

### Fixed

- Preserve cursor position when running format-on-save (#27).
```

**Avoid:**

```markdown
### Changed

- Updated `src/app/features/tree/store.ts` and refactored helper functions.
```

## Cutting a Release (Maintainers)

When releasing version `X.Y.Z`:

1. Update version numbers in `.version`, `package.json`, `src-tauri/Cargo.toml`, and `src-tauri/tauri.conf.json`.
2. In `CHANGELOG.md`, rename `## [Unreleased]` contents into a new `## [X.Y.Z] - YYYY-MM-DD` section and delete any empty subsections under that release.
3. Add a fresh `## [Unreleased]` section at the top.
4. Update the comparison links at the bottom of `CHANGELOG.md`:

```markdown
[Unreleased]: [https://github.com/amphiseum/shellhaven-studio/compare/vX.Y.Z...HEAD](https://github.com/amphiseum/shellhaven-studio/compare/vX.Y.Z...HEAD)
[X.Y.Z]: [https://github.com/amphiseum/shellhaven-studio/compare/vPREV...vX.Y.Z](https://github.com/amphiseum/shellhaven-studio/compare/vPREV...vX.Y.Z)
```
