#!/bin/bash
# setup.sh — Scenario S4.3.1 "The Web App Can't Reach the Database"
# Idempotent. Web on frontend-net; db exists but on NO shared network (cause #1).

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker pull postgres:16-alpine >/dev/null 2>&1 || true
docker pull nginx:alpine >/dev/null 2>&1 || true

docker rm -f web-1 db-1 probe 2>/dev/null || true
docker network rm shop-frontend shop-backend 2>/dev/null || true
docker network create shop-frontend >/dev/null

# The web app ("checkout") on the frontend network only
docker run -d --name web-1 --network shop-frontend alpine:3.19 sleep 1000 >/dev/null

# The database — running, but never attached to a network the web app shares
docker run -d --name db-1 -e POSTGRES_PASSWORD=studentpw postgres:16-alpine >/dev/null
sleep 2

echo "fixture ready: web-1 on shop-frontend; db-1 on default bridge"
