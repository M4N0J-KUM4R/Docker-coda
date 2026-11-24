#!/bin/bash
# setup.sh — Scenario S4.2.2 "Bind-Mount Permission Hell"
# Idempotent. Creates a host folder owned by a uid that is not 1000.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
mkdir -p /tmp/s422-share
# A folder from "another teammate" (uid 1001)
docker run --rm -v /tmp/s422-share:/d alpine:3.19 sh -c 'echo teammate > /d/notes.txt'
chown -R 1001:1001 /tmp/s422-share 2>/dev/null || true
docker rm -f devbox 2>/dev/null || true

exit 0
