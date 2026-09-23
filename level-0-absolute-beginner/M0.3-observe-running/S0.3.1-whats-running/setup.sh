#!/bin/bash
# setup.sh — Scenario S0.3.1 "What's Running on This Machine?"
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

# Clean up any leftover containers from a previous run of this scenario
for name in observer-nginx observer-redis observer-alpine-1 observer-alpine-2 observer-hello; do
  docker rm -f "$name" 2>/dev/null || true
done

# Pre-pull required images so step 1 doesn't hang on downloads
docker pull nginx:alpine >/dev/null 2>&1 || true
docker pull redis:alpine >/dev/null 2>&1 || true
docker pull alpine:3.19 >/dev/null 2>&1 || true
docker pull hello-world >/dev/null 2>&1 || true

# Start three running containers in the background — the learner will see these in docker ps
docker run -d --name observer-nginx nginx:alpine >/dev/null
docker run -d --name observer-redis redis:alpine >/dev/null
docker run -d --name observer-alpine-1 alpine:3.19 sleep 600 >/dev/null
docker run -d --name observer-alpine-2 alpine:3.19 sleep 600 >/dev/null

# Create a stopped container (hello-world prints and exits)
docker run --name observer-hello hello-world >/dev/null 2>&1 || true

exit 0
