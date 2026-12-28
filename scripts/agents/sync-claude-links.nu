#!/usr/bin/env nu

def main [root?: string] {
    let base = $root | default (pwd)
    let src_dir = $base | path join ".agents" "skills"
    let dst_dir = $base | path join ".claude" "skills"

    mkdir $dst_dir

    let existing_links = (
        try {
            ls $dst_dir | where type == symlink
        } catch {
            []
        }
    )
    for entry in $existing_links {
        let name = $entry.name | path basename
        let expected = $src_dir | path join $name "SKILL.md"
        if not ($expected | path exists) {
            rm $entry.name
        }
    }

    if not ($src_dir | path exists) {
        return
    }

    let skills = (
        ls $src_dir
        | where type == dir
        | get name
        | where {|dir| ($dir | path join "SKILL.md") | path exists }
    )

    for skill in $skills {
        let name = $skill | path basename
        let target = $"../../.agents/skills/($name)"
        let link = $dst_dir | path join $name
        ^ln -sfn $target $link
    }
}
