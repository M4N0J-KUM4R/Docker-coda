#!/bin/bash
# setup.sh — Scenario S1.2.1 "Same Command, Different Program"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true

exit 0
