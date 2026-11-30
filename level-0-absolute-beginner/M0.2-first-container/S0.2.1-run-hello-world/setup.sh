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

# Reset this image so the learner can observe Docker pulling it on first run.
docker rm -f $(docker ps -aq --filter "ancestor=hello-world") 2>/dev/null || true
docker image rm hello-world:latest >/dev/null 2>&1 || true

exit 0
