#!/usr/bin/env nu

def main [root?: string, --dry-run(-n)] {
    let default_root = if ($env.DEVENV_ROOT? | default "" | is-empty) {
        pwd
    } else {
        $env.DEVENV_ROOT
    }
    let base = $root | default $default_root

    let targets = [
        ".devenv"
        ".direnv"
    ]

    for dir in $targets {
        let target = $base | path join $dir

        if not ($target | path exists) {
            print $"skip: ($target) does not exist"
            continue
        }

        if $dry_run {
            print $"would remove: ($target)"
        } else {
            rm --recursive --force $target
            print $"removed: ($target)"
        }
    }
}
