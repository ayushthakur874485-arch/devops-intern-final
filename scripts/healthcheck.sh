#!/usr/bin/env bash
set -euo pipefail

url="${1:-http://localhost:8080}"
code="$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "$url" || true)"

if [ "$code" = "200" ]; then
    echo "OK: $url returned 200"
else
    echo "FAIL: $url returned $code (000 means no connection)" >&2
    exit 1
fi
