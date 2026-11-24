#!/bin/bash
# setup.sh — Scenario S3.4.1 "Stop Running as Root"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker pull nginx:alpine >/dev/null 2>&1 || true
mkdir -p /tmp/s341
docker rm -f rootapp userapp 2>/dev/null || true

exit 0
