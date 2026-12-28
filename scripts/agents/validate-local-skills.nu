#!/usr/bin/env nu

def main [...files: path] {
    mut errors = []

    for file in $files {
        let dir_name = $file | path dirname | path basename
        let parsed = (
            open --raw $file
            | parse --regex '(?s)\A---\r?\n(?P<yaml>.*?)\r?\n---(?:\r?\n|\z)'
        )

        if ($parsed | is-empty) {
            $errors = ($errors | append $"($file): missing or malformed YAML frontmatter")
            continue
        }

        let meta = (
            try {
                $parsed.0.yaml | from yaml
            } catch {
                null
            }
        )
        if ($meta | is-empty) or (($meta | describe) !~ '^record') {
            $errors = ($errors | append $"($file): frontmatter is not a YAML mapping")
            continue
        }

        let name = $meta.name?
        if (($name | describe) != "string") or (($name | str trim) | is-empty) {
            $errors = ($errors | append $"($file): missing non-empty 'name'")
        } else if $name != $dir_name {
            $errors = (
                $errors
                | append $"($file): frontmatter name '($name)' must match folder '($dir_name)'"
            )
        }

        let desc = $meta.description?
        if (($desc | describe) != "string") or (($desc | str trim) | is-empty) {
            $errors = ($errors | append $"($file): missing non-empty 'description'")
        }
    }

    if not ($errors | is-empty) {
        for err in $errors {
            print --stderr $"ERROR: ($err)"
        }
        exit 1
    }
}
