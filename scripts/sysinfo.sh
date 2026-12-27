#!/usr/bin/env bash
set -euo pipefail

echo "User: $(id -un) (EUID: $(id -u))"
echo "Hostname: $(hostname)"
echo "Kernel: $(uname -r)"
echo "Date: $(date +%Y-%m-%dT%H:%M:%S%z)"
echo "--- Disk ---"
df -h
echo "--- Memory ---"
free -h
if docker info >/dev/null 2>&1; then
    echo "Docker daemon: running"
else
    echo "Docker daemon: not reachable"
fi
