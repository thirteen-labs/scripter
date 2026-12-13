#!/usr/bin/env bash
# count-loc.sh — counts lines of code in a project.
# Run: bash common/count-loc.sh [path]

path="${1:-.}"
find "$path" -type f \( -name '*.sh' -o -name '*.ps1' -o -name '*.py' -o -name '*.js' -o -name '*.ts' -o -name '*.go' -o -name '*.c' -o -name '*.cpp' -o -name '*.java' \) -print0 |
    xargs -0 wc -l 2>/dev/null | tail -1
