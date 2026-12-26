#!/usr/bin/env nu

def main [root?: string] {
    if ($env.DEVCONTAINER? | default "" | is-empty) {
        return
    }

    let base = $root | default (pwd)
    let profile_bin = $base | path join ".devenv" "profile" "bin"

    if (not ($profile_bin | path exists)) and ($env.DEVENV_ROOT? | default "" | is-empty) {
        do {
            cd $base
            ^devenv shell -- true
        }
    }

    if not ($profile_bin | path exists) {
        return
    }

    mkdir /usr/local/bin

    let tools = [
        "cargo"
        "cargo-clippy"
        "cargo-fmt"
        "cargo-tauri"
        "nil"
        "nixd"
        "nixfmt"
        "node"
        "npm"
        "npx"
        "rust-analyzer"
        "rustc"
        "rustfmt"
        "tsc"
        "typescript-language-server"
    ]

    for tool in $tools {
        let src = $profile_bin | path join $tool
        if ($src | path exists) {
            ^ln -sfn $src ("/usr/local/bin" | path join $tool)
        }
    }
}
