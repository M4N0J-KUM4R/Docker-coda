#!/bin/bash
# setup.sh — Scenario S0.2.1 "Run Hello World"
# Idempotent: running it twice produces the same state.

set -e

# Check docker is available and running
if ! command -v docker >/dev/null 2>&1; then
  echo "FAIL: docker is not installed or not on PATH." >&2
  exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

# Pre-pull hello-world so step 1 doesn't hang on download the first time
docker pull hello-world >/dev/null 2>&1 || true

# Make sure no leftover hello-world container is hanging around
docker rm -f $(docker ps -aq --filter "ancestor=hello-world") 2>/dev/null || true

exit 0
