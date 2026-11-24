#!/bin/bash
# setup.sh — S6.6.1 "The Database Container Is Slow. Is It Docker's Fault?"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s661-db >/dev/null 2>&1 || true
docker volume create s661-data >/dev/null 2>&1 || true
rm -rf /tmp/s661-bind && mkdir -p /tmp/s661-bind

docker run -d --name s661-db busybox:latest sleep 3600 >/dev/null
echo "Lab ready. Container s661-db is running, volume s661-data and bind dir /tmp/s661-bind exist."
exit 0
