#!/bin/bash
# setup.sh — Scenario S1.1.1 "Where Did That File Come From?"
# Idempotent: running it twice produces the same state.

set -e

if ! command -v docker >/dev/null 2>&1; then
  echo "FAIL: docker is not installed or not on PATH." >&2
  exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

# Pre-pull alpine so step 1 does not hang on a slow download
docker pull alpine:3.19 >/dev/null 2>&1 || true

# Clean any leftover container from a previous attempt
docker rm -f $(docker ps -aq --filter "ancestor=alpine:3.19") 2>/dev/null || true

exit 0
