#!/usr/bin/env nu

def main [] {
    let staged = (
        ^git diff --cached --name-only --diff-filter=ACMR
        | lines
        | where {|p| not ($p | is-empty) }
    )

    if ($staged | is-empty) {
        return
    }

    let unstaged = (
        ^git diff --name-only
        | lines
        | where {|p| not ($p | is-empty) }
    )

    mut to_restage = []

    for file in $staged {
        if not ($file | path exists) {
            continue
        }

        if not ($file | path exists) or (($file | path type) != "file") {
            continue
        }

        if ($unstaged | any {|u| $u == $file }) {
            print $"auto-format: skipping partially staged file ($file)"
            continue
        }

        let ext = (
            $file
            | path parse
            | get extension
            | str lowercase
        )

        let ran = match $ext {
            "rs" => {
                if not (which rustfmt | is-empty) {
                    ^rustfmt --edition 2024 $file
                    true
                } else { false }
            }
            "toml" => {
                if not (which tombi | is-empty) {
                    ^tombi format $file
                    true
                } else { false }
            }
            "nix" => {
                if not (which nixfmt | is-empty) {
                    ^nixfmt $file
                    true
                } else { false }
            }
            "nu" => {
                if not (which nufmt | is-empty) {
                    ^nufmt --config nufmt.nuon $file
                    true
                } else { false }
            }
            "ts" | "tsx" | "js" | "jsx" | "mjs" | "cjs" | "vue" | "astro" | "json" | "css" | "scss" | "html" | "md" | "yaml" | "yml" => {
                if ("node_modules/.bin/prettier" | path exists) {
                    ^./node_modules/.bin/prettier --write --ignore-unknown $file
                    true
                } else { false }
            }
            _ => { false }
        }

        if $ran {
            $to_restage = ($to_restage | append $file)
        }
    }

    if not ($to_restage | is-empty) {
        ^git add -- ...$to_restage
    }
}
