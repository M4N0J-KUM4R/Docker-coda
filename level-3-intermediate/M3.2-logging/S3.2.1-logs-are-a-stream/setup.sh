#!/bin/bash
# setup.sh — Scenario S3.2.1 "Logs Are a Stream, Not a File"
# Idempotent. Starts two apps: one logging right (stdout), one logging wrong (file).

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker rm -f logs-good logs-bad 2>/dev/null || true

# The good app: writes to stdout (what Docker collects)
docker run -d --name logs-good alpine:3.19 sh -c \
  'while true; do echo "[$(date +%T)] healthy request handled"; sleep 5; done'
# The bad app: writes to a file inside the container
docker run -d --name logs-bad alpine:3.19 sh -c \
  'while true; do echo "[$(date +%T)] healthy request handled" >> /var/log/app.log; sleep 5; done'

exit 0
