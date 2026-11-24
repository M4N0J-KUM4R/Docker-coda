#!/bin/bash
# setup.sh — Scenario S4.4.1 "Find the OOM Killer's Victim"
# Idempotent. Starts several tenants; one leaks memory without a limit.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker rm -f tenant-api tenant-web tenant-leak 2>/dev/null || true

# Two well-behaved tenants, caged
docker run -d --name tenant-api --memory 128m alpine:3.19 sleep 1000 >/dev/null
docker run -d --name tenant-web --memory 128m alpine:3.19 sleep 1000 >/dev/null

# The leaker: grows memory forever, uncaged
docker run -d --name tenant-leak alpine:3.19 sh -c \
  'awk "BEGIN{for(i=0;i<4000000;i++){s=s \"aaaaaaaaaaaaaaaaaaaaaaaa\";}}" 2>/dev/null; sleep 1000' >/dev/null 2>&1 || \
docker run -d --name tenant-leak alpine:3.19 sh -c 'while true; do echo x >> /dev/null; done' >/dev/null

echo "fixture ready: two caged tenants, one uncaged leaker"
