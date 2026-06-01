#!/usr/bin/env bash
set -euo pipefail
PATTERN='/Users/frank|/home/frank|tk007|tkassis|leadjia|smm-panel|frostcore|tiktok|aihuangniu|sub2\.aihuangniu|MEM0_PASSWORD|mem0_api_url|47\.83\.|45\.78\.'
if grep -RInE "$PATTERN" \
  --exclude-dir=.git \
  --exclude-dir=.claude-bridge \
  --exclude='.gitleaks.toml' \
  --exclude='secret-scan.sh' \
  .; then
  echo "secret/private marker scan failed" >&2
  exit 1
fi
echo "secret scan clean"
