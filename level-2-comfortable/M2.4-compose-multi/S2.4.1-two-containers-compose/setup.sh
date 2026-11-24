#!/bin/bash
# setup.sh — Scenario S2.4.1 "Two Containers, One File"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker compose version >/dev/null 2>&1 || {
  echo "FAIL: docker compose is not available (need Docker with compose v2)." >&2
  exit 1
}

docker pull nginx:alpine >/dev/null 2>&1 || true
docker pull redis:alpine >/dev/null 2>&1 || true

# Project folder (learner writes compose.yaml themselves)
mkdir -p /tmp/s241
docker compose -p s241 down --remove-orphans >/dev/null 2>&1 || true

exit 0
