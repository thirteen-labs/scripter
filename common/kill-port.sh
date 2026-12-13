#!/usr/bin/env bash
# kill-port.sh — kills processes listening on a given port.
# Run: bash common/kill-port.sh 3000

port="${1:-}"
if [ -z "$port" ]; then
    echo "Usage: kill-port.sh <port>"
    exit 1
fi

pids=$(lsof -ti:"$port" 2>/dev/null || ss -ltnp 2>/dev/null | grep ":$port " | grep -o 'pid=[0-9]*' | cut -d= -f2)
if [ -z "$pids" ]; then
    echo "No process on port $port."
    exit 0
fi
echo "$pids" | xargs -r kill -9
echo "Killed processes on port $port."
