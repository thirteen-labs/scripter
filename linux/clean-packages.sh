#!/usr/bin/env bash
# clean-packages.sh — cleans apt cache and removes unused packages.
# Run: sudo bash linux/clean-packages.sh

if ! command -v apt-get >/dev/null 2>&1; then
    echo "apt-get not found."
    exit 1
fi

sudo apt-get autoremove -y
sudo apt-get clean
sudo apt-get autoclean
echo "Done."
