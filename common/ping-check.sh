#!/usr/bin/env bash
# ping-check.sh — checks internet connectivity.
# Run: bash common/ping-check.sh [host]

host="${1:-8.8.8.8}"
if ping -c 1 -W 2 "$host" >/dev/null 2>&1; then
    echo "OK: $host reachable."
else
    echo "FAIL: $host unreachable."
    exit 1
fi
