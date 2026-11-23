#!/bin/bash
# setup.sh — Scenario S1.4.1 "Inside a Running Container"
# Idempotent. Starts a small "web app" container with a clue inside.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker rm -f websrv 2>/dev/null || true
docker pull nginx:alpine >/dev/null 2>&1

# A tiny web server with a planted configuration file the learner must find
docker run -dit --name websrv nginx:alpine sh -c \
  "echo 'APP_ENV=staging' > /etc/app-config.txt && nginx -g 'daemon off;'"

exit 0
