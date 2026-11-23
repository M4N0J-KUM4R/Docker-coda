#!/bin/bash
# setup.sh — Scenario S1.5.2 "Your First Volume"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker rm -f notes-app notes-app-v2 2>/dev/null || true

# The notes volume may exist from a previous attempt; that is fine — keep it.
exit 0
