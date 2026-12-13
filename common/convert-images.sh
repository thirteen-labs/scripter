#!/usr/bin/env bash
# convert-images.sh — converts images in a folder to a target format.
# Requires ImageMagick. Run: bash common/convert-images.sh /path png

dir="${1:-.}"
fmt="${2:-png}"
if ! command -v convert >/dev/null 2>&1; then
    echo "ImageMagick not found."
    exit 1
fi
for f in "$dir"/*; do
    [ -f "$f" ] || continue
    case "$f" in
        *.jpg|*.jpeg|*.png|*.gif|*.webp) ;;
        *) continue ;;
    esac
    base=$(basename "$f" | sed 's/\.[^.]*$//')
    convert "$f" "$dir/$base.$fmt"
    echo "Converted: $f -> $base.$fmt"
done
