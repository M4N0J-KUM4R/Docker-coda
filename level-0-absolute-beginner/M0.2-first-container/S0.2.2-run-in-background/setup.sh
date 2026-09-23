#!/bin/bash
# setup.sh — Scenario S0.2.2 "Run a Container in the Background"
# Idempotent: running it twice produces the same state.

set -e

if ! command -v docker >/dev/null 2>&1; then
  echo "FAIL: docker is not installed." >&2
  exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

# Pre-pull nginx so step 1 doesn't hang on download
docker pull nginx:alpine >/dev/null 2>&1 || true

# Clean up any leftover containers from a previous run of this scenario
docker rm -f my-nginx-foreground 2>/dev/null || true
docker rm -f my-nginx-background 2>/dev/null || true

exit 0
