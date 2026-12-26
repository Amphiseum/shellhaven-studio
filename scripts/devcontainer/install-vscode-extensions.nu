def main [root?: string] {
    let candidates = (
        ["code" "code-insiders" "codium"]
        | where {|cmd| not (which $cmd | is-empty)}
    )

    if ($candidates | is-empty) {
        return
    }

    let cli = $candidates | first
    let base = $root | default (pwd)
    let devcontainer_file = $base | path join ".devcontainer" "devcontainer.json"
    let extensions_file = $base | path join ".vscode" "extensions.json"

    let extensions = if ($devcontainer_file | path exists) {
        (open $devcontainer_file).customizations?.vscode?.extensions? | default []
    } else if ($extensions_file | path exists) {
        (open $extensions_file).recommendations? | default []
    } else {
        []
    }

    if ($extensions | is-empty) {
        return
    }

    let list_result = run-external $cli "--list-extensions" "--show-versions" | complete
    if $list_result.exit_code != 0 {
        return
    }

    let installed_raw = (
        $list_result.stdout
        | lines
        | each {|line| $line | str trim | str lowercase}
        | where {|line| $line != ""}
    )
    let installed_ids = $installed_raw | each {|line| $line | split row "@" | first}

    for ext in $extensions {
        let target = $ext | str lowercase
        let is_installed = if ($target | str contains "@") {
            $target in $installed_raw
        } else {
            $target in $installed_ids
        }

        if not $is_installed {
            run-external $cli "--install-extension" $ext "--force"
        }
    }
}
