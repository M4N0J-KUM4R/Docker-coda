#!/bin/bash
# setup.sh — Scenario S3.8.1 "Run Your Own Private Registry"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull registry:2 >/dev/null 2>&1 || true
docker pull alpine:3.19 >/dev/null 2>&1 || true

docker rm -f registry s381-worker 2>/dev/null || true

# Run a local private registry on the classic port 5000
docker run -d --name registry -p 127.0.0.1:5000:5000 registry:2 >/dev/null
sleep 2
curl -s http://127.0.0.1:5000/v2/_catalog || true

exit 0
