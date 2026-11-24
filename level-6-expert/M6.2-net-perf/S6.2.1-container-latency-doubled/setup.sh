#!/bin/bash
# setup.sh — S6.2.1 "Container-to-Container Latency Doubled Overnight"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s621-api s621-cache s621-neighbour >/dev/null 2>&1 || true
docker network create s621-net >/dev/null 2>&1 || true

docker run -d --name s621-api --network s621-net busybox:latest sleep 3600 >/dev/null
docker run -d --name s621-cache --network s621-net busybox:latest sleep 3600 >/dev/null

echo "Lab ready. Two quiet containers on s621-net. The neighbour arrives in step 2."
exit 0
