#!/bin/bash
# setup.sh — Scenario S0.3.2 "What Did That Container Just Do? (logs)"
# Idempotent: running it twice produces the same state.

set -e

if ! command -v docker >/dev/null 2>&1; then
  echo "FAIL: docker is not installed." >&2
  exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

# Clean up leftovers from a previous run
for name in logs-nginx logs-hello logs-noisy; do
  docker rm -f "$name" 2>/dev/null || true
done

# Pre-pull required images
docker pull nginx:alpine >/dev/null 2>&1 || true
docker pull hello-world >/dev/null 2>&1 || true
docker pull alpine:3.19 >/dev/null 2>&1 || true

# Start a detached nginx container
docker run -d --name logs-nginx nginx:alpine >/dev/null

# Start a stopped hello-world container
docker run --name logs-hello hello-world >/dev/null 2>&1 || true

# Start an "alpine" container that prints a numbered line every 2 seconds
# (this lets us demonstrate `docker logs --follow`)
docker run -d --name logs-noisy alpine:3.19 sh -c 'i=1; while true; do echo "log line $i at $(date +%T)"; i=$((i+1)); sleep 2; done' >/dev/null

exit 0
