#!/usr/bin/env bash
# find-large-files.sh — lists files larger than a given size.
# Run: bash common/find-large-files.sh [path] [sizeMB]
# Example: bash common/find-large-files.sh . 100

path="${1:-.}"
size="${2:-100}"
find "$path" -type f -size +"${size}M" -printf "%s %p\n" 2>/dev/null | sort -nr | head -50
