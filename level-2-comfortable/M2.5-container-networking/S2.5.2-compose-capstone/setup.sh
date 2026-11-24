#!/bin/bash
# setup.sh — Scenario S2.5.2 "Capstone: Full Stack in Compose"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker compose version >/dev/null 2>&1 || {
  echo "FAIL: docker compose is not available." >&2
  exit 1
}

docker pull postgres:16-alpine >/dev/null 2>&1 || true
docker pull alpine:3.19 >/dev/null 2>&1 || true

mkdir -p /tmp/s252
docker compose -p s252 down --remove-orphans -v >/dev/null 2>&1 || true

exit 0
