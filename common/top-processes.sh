#!/usr/bin/env bash
# top-processes.sh — shows top processes by CPU and memory.
# Run: bash common/top-processes.sh

echo "=== Top by CPU ==="
ps aux --sort=-%cpu | head -11
echo
echo "=== Top by Memory ==="
ps aux --sort=-%mem | head -11
