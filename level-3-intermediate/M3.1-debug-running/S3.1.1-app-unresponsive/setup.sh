#!/bin/bash
# setup.sh — Scenario S3.1.1 "Running but Unresponsive"
# Idempotent. Starts a container whose app is deadlocked (running, not answering).

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker rm -f shop-api 2>/dev/null || true

# The "app": started, then deadlocked (busy loop) — running but useless.
# Logs leave the clue.
docker run -d --name shop-api --entrypoint sh alpine:3.19 -c \
  'echo "[api] starting on port 8080"; echo "[api] waiting for lock..."; while true; do :; done'
docker publish 127.0.0.1:18080:8080 shop-api >/dev/null 2>&1 || true

exit 0
