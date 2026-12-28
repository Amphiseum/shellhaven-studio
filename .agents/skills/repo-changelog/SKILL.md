---
name: repo-changelog
description: Update CHANGELOG.md following Keep a Changelog rules when making user-facing changes in Shellhaven Studio.
---

# Updating `CHANGELOG.md`

Read `docs/contributing/Changelog.md` for full guidelines. Follow these strict rules whenever a task requires a changelog update.

## When to Edit

- **Update `CHANGELOG.md`** for any user-facing feature, bug fix, breaking change, security fix, or packaging change.
- **Do NOT touch `CHANGELOG.md`** for typos, formatting-only commits, internal refactors with no behavior change, or test/CI-only tweaks (unless explicitly asked).

## Strict Rules

1. **Only edit under `## [Unreleased]`.** Never modify previously released version sections.
2. **Never invent a release version or date.** Only maintainers cut versions during a release task.
3. **Use the exact Keep a Changelog headings:** `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security`. Do not invent custom headings.
4. **Write user-facing entries, not commit logs.** Describe observable behavior in one line ending with a period. Do not list internal file paths or helper renames unless they are public config paths (e.g. `.shellhaven-studio/settings.json`).
5. **Mark breaking changes** with a `**Breaking:** ` prefix.
6. **Do not invent PR or issue numbers.** Only include `(#123)` if the issue or PR number is explicitly given in the task.
7. **Keep existing formatting intact** and run `proj-fmt` after editing.

## Example Edit

```markdown
## [Unreleased]

### Added

- Language detection using file extensions and shebang headers.

### Fixed

- Prevent file tree refresh from collapsing open folders.
```
