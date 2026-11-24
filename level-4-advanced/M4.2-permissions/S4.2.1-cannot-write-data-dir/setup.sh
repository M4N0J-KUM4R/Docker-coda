#!/bin/bash
# setup.sh — Scenario S4.2.1 "Permission Denied on the Data Directory"
# Idempotent. Creates a volume owned by root while the app runs as uid 1000.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker volume rm s421-data >/dev/null 2>&1 || true
docker volume create s421-data >/dev/null
docker rm -f shop-db 2>/dev/null || true

# Pre-create the data dir as root inside the volume (like an old image or a run-once init did)
docker run --rm -v s421-data:/data alpine:3.19 sh -c 'mkdir -p /data/store && chown 0:0 /data/store'

exit 0
