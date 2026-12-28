# Commits

Use [Conventional Commits](https://www.conventionalcommits.org/):

```text
<type>(<optional-scope>): <short imperative summary>
```

## Types

- `feat` - new feature
- `fix` - bug fix
- `refactor` - code change that neither fixes a bug nor adds a feature
- `docs` - documentation only
- `test` - adding or updating tests
- `chore` - tooling, Nix, dependencies, config, or housekeeping

## Common Scopes

`app`, `tauri`, `editor`, `nix`, `devcontainer`, `docs`, `agents`, `ci`

## Guidelines

- Keep the subject line under 72 characters, lowercase, no trailing period.
- One logical change per commit.
- Explain _why_ in the commit body when the diff isn't self-evident.

Examples:

```text
feat(tauri): add command to read shellhaven.mire
fix(editor): preserve cursor position on format
chore(nix): add narancia pre-commit hook
docs(contributing): fill out PR and label guidelines
```
