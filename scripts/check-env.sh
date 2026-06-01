#!/usr/bin/env bash
set -euo pipefail
echo "Open Agent Workflow env check"
for c in bash git; do command -v "$c" >/dev/null || { echo "missing: $c" >&2; exit 1; }; done
echo "OK"
