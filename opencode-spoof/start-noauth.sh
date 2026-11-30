#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"
export OPENCODE_API_KEY="${OPENCODE_API_KEY:-public}"
export OPENCODE_SPOOF_PORT="${OPENCODE_SPOOF_PORT:-8789}"
exec bun packages/spoof/spoof.mjs
