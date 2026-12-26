def main [root?: string] {
    let base = $root | default (pwd)
    let settings_dir = $base | path join ".vscode" "settings.d"
    let out = $base | path join ".vscode" "settings.json"

    if not ($settings_dir | path exists) {
        return
    }

    let files = (
        ls $settings_dir
        | where type == file
        | where {|row| $row.name | str ends-with ".json"}
        | get name
        | sort
    )

    let local_file = $base | path join ".vscode" "settings.local.json"
    let all_files = if ($local_file | path exists) {
        $files | append $local_file
    } else {
        $files
    }

    if ($all_files | is-empty) {
        return
    }

    let existing = if ($out | path exists) {
        let raw = open --raw $out | str trim
        if ($raw | is-empty) {
            {}
        } else {
            $raw | from json
        }
    } else {
        {}
    }

    let merged = (
        $all_files
        | reduce --fold $existing {|file, acc|
            $acc | merge deep --strategy overwrite (open $file)
        }
    )

    if ($out | path exists) and ($merged == $existing) {
        return
    }

    let tmp = $"($out).tmp"
    $merged | to json --indent 4 | save --force $tmp
    mv --force $tmp $out
}
