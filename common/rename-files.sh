#!/usr/bin/env bash
# rename-files.sh — renames files in a folder to lowercase with dashes.
# Run: bash common/rename-files.sh /path/to/folder

dir="${1:-.}"
for f in "$dir"/*; do
    [ -e "$f" ] || continue
    base=$(basename "$f")
    new=$(echo "$base" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')
    if [ "$base" != "$new" ]; then
        mv -n "$f" "$dir/$new"
        echo "Renamed: $base -> $new"
    fi
done
