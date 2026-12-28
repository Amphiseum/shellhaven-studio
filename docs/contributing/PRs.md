# Pull Requests

## Rules

- **One concern per PR**: Don't bundle unrelated refactors or formatting churn.
- **Protected paths need a dedicated PR**: See [`CONTRIBUTING.md`](../../CONTRIBUTING.md#protected-paths) and apply the `protected-path` label.
- **Checks must pass**: before requesting review: `proj-fmt`, `proj-lint`, and `cargo test --workspace`.

## PR Description

Include:

1. **What & Why**: Short summary of the change and linked issue (`Closes #123`).
2. **Verification**: Commands run and manual checks performed (add screenshots for UI changes).
3. **Dependencies**: Call out any new crates or npm packages and why they are needed.
4. **AI Disclosure**: Note substantial AI assistance per [`AI_POLICY.md`](../../AI_POLICY.md) and add the `ai-assisted` label if applicable.

## Review

- Maintainers review for architecture boundaries, Rust safety lints, and scope discipline.
- Address feedback with clear follow-up commits, avoid force-pushing mid-review unless asked.
    - Stay nice and friendly
