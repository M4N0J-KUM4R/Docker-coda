#!/bin/bash
# setup.sh — Scenario S1.5.1 "The Restart That Ate the Data"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker rm -f notes-app 2>/dev/null || true

exit 0
