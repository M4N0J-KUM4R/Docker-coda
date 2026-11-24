#!/bin/bash
# setup.sh — Scenario S3.6.1 "Bind Mount vs Named Volume"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
mkdir -p /tmp/s361-bind
echo "host original" > /tmp/s361-bind/file.txt
docker volume rm s361-vol >/dev/null 2>&1 || true
docker rm -f with-bind with-vol 2>/dev/null || true

exit 0
