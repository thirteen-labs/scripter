#!/usr/bin/env bash
# backup-dir.sh — backs up a directory to a timestamped tar.gz.
# Run: bash common/backup-dir.sh /path/to/dir [dest]

src="${1:-.}"
dest="${2:-.}"
stamp=$(date +%Y-%m-%d_%H%M%S)
name=$(basename "$src")
out="$dest/$name-$stamp.tar.gz"
tar -czf "$out" -C "$(dirname "$src")" "$name"
echo "Created: $out"
