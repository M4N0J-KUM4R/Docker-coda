#!/bin/bash
# setup.sh — Scenario S3.5.1 "Design Your Own Network Topology"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker pull nginx:alpine >/dev/null 2>&1 || true
docker rm -f frontend db intruder 2>/dev/null || true
docker network rm frontend-net backend-net 2>/dev/null || true

exit 0
