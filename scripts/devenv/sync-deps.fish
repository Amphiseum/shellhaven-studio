#!/usr/bin/env fish

function deps_hash --argument-names root
    set -l files
    for name in package.json package-lock.json
        set -l file_path "$root/$name"
        if test -f "$file_path"
            set -a files "$file_path"
        end
    end

    if test (count $files) -eq 0
        return 1
    end

    set -l sum_line
    if type -q sha256sum
        set sum_line (cat $files | sha256sum)
    else if type -q shasum
        set sum_line (cat $files | shasum -a 256)
    else
        echo "sync-deps: neither sha256sum nor shasum found" >&2
        return 1
    end

    string match -r '^[0-9a-fA-F]+' -- $sum_line
end

function main --argument-names root
    if test -z "$root"
        if set -q DEVENV_ROOT; and test -n "$DEVENV_ROOT"
            set root "$DEVENV_ROOT"
        else
            set root (pwd)
        end
    end

    if not test -f "$root/package.json"
        exit 0
    end

    set -l current_hash (deps_hash "$root")
    or exit 1

    set -l stamp_file "$root/node_modules/.deps-hash"
    set -l prettier_bin "$root/node_modules/.bin/prettier"

    set -l needs_sync 0
    if not test -x "$prettier_bin"
        set needs_sync 1
    else if not test -f "$stamp_file"
        set needs_sync 1
    else
        set -l saved_hash (string trim < "$stamp_file")
        if test (count $saved_hash) -ne 1; or test "$saved_hash[1]" != "$current_hash"
            set needs_sync 1
        end
    end

    if test $needs_sync -eq 0
        exit 0
    end

    echo "Syncing npm dependencies..."
    pushd "$root" >/dev/null
    or exit 1

    if test -f "$root/package-lock.json"
        npm ci --no-audit --no-fund
        or npm install --no-audit --no-fund
    else
        npm install --no-audit --no-fund
    end

    set -l npm_status $status
    popd >/dev/null

    if test $npm_status -ne 0
        echo "sync-deps: npm sync failed (exit $npm_status)" >&2
        exit $npm_status
    end

    set -l updated_hash (deps_hash "$root")
    or exit 1
    echo "$updated_hash" > "$stamp_file"
end

main $argv
