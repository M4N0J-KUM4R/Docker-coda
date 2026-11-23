#!/bin/bash
# setup.sh — Scenario S1.1.2 "I Changed a File in the Container — Is It Saved?"
# Idempotent.

set -e

if ! command -v docker >/dev/null 2>&1; then
  echo "FAIL: docker is not installed or not on PATH." >&2
  exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true

exit 0
