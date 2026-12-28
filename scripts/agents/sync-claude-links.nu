#!/usr/bin/env nu

def read-managed [dir: path] {
    let file = $dir | path join ".nix-managed"
    if not ($file | path exists) {
        return []
    }

    open --raw $file
    | lines
    | each {|line| $line | str trim }
    | where {|line| not ($line | is-empty) }
}

def main [root?: string] {
    let base = $root | default (pwd)
    let src_dir = $base | path join ".agents" "skills"
    let dst_dir = $base | path join ".claude" "skills"

    mkdir $dst_dir

    let managed = (
        (read-managed $src_dir)
        | append (read-managed $dst_dir)
        | uniq
    )

    let existing_links = (
        try {
            ls $dst_dir | where type == symlink
        } catch {
            []
        }
    )
    for entry in $existing_links {
        let name = $entry.name | path basename
        if $name in $managed {
            continue
        }
        let expected = $src_dir | path join $name "SKILL.md"
        if not ($expected | path exists) {
            rm $entry.name
        }
    }

    if not ($src_dir | path exists) {
        return
    }

    let local_skills = (
        ls $src_dir
        | where type == dir
        | get name
        | where {|dir|
            let name = $dir | path basename
            (not ($name in $managed)) and (($dir | path join "SKILL.md") | path exists)
        }
    )

    for skill in $local_skills {
        let name = $skill | path basename
        let target = $"../../.agents/skills/($name)"
        let link = $dst_dir | path join $name

        # Never clobber a real directory managed elsewhere
        if ($link | path type | default "") == "dir" {
            continue
        }

        ^ln -sfn $target $link
    }
}
