#!/bin/bash
# setup.sh — Scenario S4.3.2 "Container A Can Talk to B but Not to C"
# Idempotent. A shares a network with B; C is on another network.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true

docker rm -f ct-a ct-b ct-c 2>/dev/null || true
docker network rm net-x net-y 2>/dev/null || true

docker network create net-x >/dev/null
docker network create net-y >/dev/null

docker run -d --name ct-a --network net-x alpine:3.19 sleep 1000 >/dev/null
docker run -d --name ct-b --network net-x alpine:3.19 sleep 1000 >/dev/null
docker run -d --name ct-c --network net-y alpine:3.19 sleep 1000 >/dev/null

echo "fixture ready: A,B on net-x; C on net-y"
