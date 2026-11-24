#!/bin/bash
# setup.sh — Scenario S2.5.1 "The App Reaches the Database by Name"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker pull nginx:alpine >/dev/null 2>&1 || true

docker network rm s251net >/dev/null 2>&1 || true
docker rm -f s251-web s251-client 2>/dev/null || true
docker network create s251net >/dev/null

# A web server on the private network (the "database stand-in")
docker run -d --name s251-web --network s251net nginx:alpine >/dev/null

exit 0
