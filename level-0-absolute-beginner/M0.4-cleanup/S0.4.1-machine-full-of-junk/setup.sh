#!/bin/bash
# setup.sh — Scenario S0.4.1 "The Machine is Full of Junk, Clean It Up"
# This setup INTENTIONALLY creates a mess for the learner to clean up.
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

# === PHASE 1: Clean up any prior state from a previous run of this scenario ===
# Remove all containers from previous runs (any name starting with "junk-" or "useful-")
docker ps -a --format '{{.Names}}' | grep -E '^(junk-|useful-)' | xargs -r docker rm -f 2>/dev/null || true

# === PHASE 2: Pre-pull all the images we'll need ===
for img in nginx:alpine python:3.11-slim alpine:3.19 redis:alpine busybox:latest hello-world; do
  docker pull "$img" >/dev/null 2>&1 || true
done

# === PHASE 3: Create the mess ===

# Running containers (some legitimate, some leftover)
docker run -d --name useful-web nginx:alpine >/dev/null
docker run -d --name junk-experiment-1 alpine:3.19 sleep 9999 >/dev/null
docker run -d --name junk-experiment-2 alpine:3.19 sleep 9999 >/dev/null
docker run -d --name junk-redis-test redis:alpine >/dev/null

# Stopped containers (already exited)
docker run --name junk-old-hello hello-world >/dev/null 2>&1 || true
docker run --name junk-failed-build busybox:latest echo "abandoned" >/dev/null 2>&1 || true
docker run --name junk-crashed-app alpine:3.19 sh -c 'exit 1' >/dev/null 2>&1 || true

# Build a tiny custom image so there's something to remove later
# (This is the "I built this and forgot about it" image)
mkdir -p /tmp/junk-build-context
echo 'FROM alpine:3.19' > /tmp/junk-build-context/Dockerfile
echo 'CMD ["echo", "junk"]' >> /tmp/junk-build-context/Dockerfile
docker build -t junk:old-experiment /tmp/junk-build-context >/dev/null 2>&1 || true
rm -rf /tmp/junk-build-context

# Create a dangling image by re-tagging
# (This makes the previous tag's image "dangling")
docker tag nginx:alpine temp:tag-for-removal 2>/dev/null || true
docker rmi temp:tag-for-removal >/dev/null 2>&1 || true

exit 0
