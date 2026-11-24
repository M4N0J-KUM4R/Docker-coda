#!/bin/bash
# setup.sh — Scenario S4.4.2 "CPU Starvation: Everything Is Slow"
# Idempotent. Starts a CPU hog plus two victims on a small machine.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker rm -f hog site-api site-worker 2>/dev/null || true

# The hog: burns one full CPU, uncaged
docker run -d --name hog alpine:3.19 sh -c 'while :; do :; done' >/dev/null

# Two victims: normal services with a light heartbeat
docker run -d --name site-api alpine:3.19 sh -c \
  'while true; do echo "[$(date +%T)] request served"; sleep 5; done' >/dev/null
docker run -d --name site-worker alpine:3.19 sh -c 'sleep 1000' >/dev/null

echo "fixture ready: 1 uncaged CPU hog, 2 normal services"
