#!/usr/bin/env bash
# clean-packages.sh — cleans Homebrew cache and removes old versions.
# Run: bash mac/clean-packages.sh

if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew not found."
    exit 1
fi

brew cleanup -s
brew autoremove
echo "Done."
