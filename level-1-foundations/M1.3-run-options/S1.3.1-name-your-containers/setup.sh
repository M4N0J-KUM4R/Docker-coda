#!/bin/bash
# setup.sh — Scenario S1.3.1 "Name Your Containers"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true

# remove any leftovers from a previous attempt
docker rm -f demo-web demo-db 2>/dev/null || true

exit 0
