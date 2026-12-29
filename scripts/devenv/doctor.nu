#!/usr/bin/env nu

def main [] {
    mut failed = false

    let env_sizes = (
        ^env -0
        | split row (char nul)
        | where {|entry| $entry | str contains "=" }
        | each {|entry|
            let parts = $entry | split row --number 2 "="
            {
                name: ($parts | first)
                bytes: ($parts | last | str length)
            }
        }
        | sort-by bytes --reverse
    )
    let largest = $env_sizes | first
    let total = $env_sizes | get bytes | math sum

    if $largest.bytes > 65536 {
        print --stderr $"FAIL: env var '($largest.name)' is ($largest.bytes) bytes - risk of execvp E2BIG. Avoid nesting nix-shell + direnv."
        $failed = true
    } else if $total > 131072 {
        print --stderr $"WARN: total env size is ($total) bytes."
    } else {
        print $"OK: env size ($total) bytes [largest: ($largest.name) = ($largest.bytes) bytes]"
    }

    let git_check = (^git status --porcelain | complete)
    if $git_check.exit_code != 0 {
        print --stderr $"FAIL: git failed: ($git_check.stderr | str trim)"
        print --stderr "      Try: git config --global --add safe.directory (pwd)"
        $failed = true
    } else {
        print "OK: git status works"
    }

    if not ("node_modules/.bin/prettier" | path exists) {
        print --stderr "FAIL: node_modules missing - run: npm install"
        $failed = true
    } else {
        print "OK: node_modules installed"
    }

    for tool in [
        "rust-analyzer"
        "rustfmt"
        "nixd"
        "nixfmt"
        "tombi"
        "node"
    ] {
        if (which $tool | is-empty) {
            print --stderr $"FAIL: ($tool) not found in PATH"
            $failed = true
        } else {
            print $"OK: ($tool) -> ((which $tool | first).path)"
        }
    }

    let fmt_check = (^rustfmt --check --edition 2024 src-tauri/src/main.rs | complete)
    if ($fmt_check.stderr | str contains "unstable") {
        print --stderr "FAIL: rustfmt.toml uses unstable features with stable rustfmt"
        $failed = true
    }

    if $failed {
        exit 1
    }
    print "\nAll checks passed. Launch VS Code with: dev-code"
}
