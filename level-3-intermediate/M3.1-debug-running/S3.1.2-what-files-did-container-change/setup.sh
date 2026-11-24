#!/bin/bash
# setup.sh — Scenario S3.1.2 "What Did the Container Change?"
# Idempotent. Starts a container and makes "hotfix" changes inside it.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull nginx:alpine >/dev/null 2>&1 || true
docker rm -f hotfix-web 2>/dev/null || true

docker run -d --name hotfix-web nginx:alpine >/dev/null

# "Someone" hotfixed the running container (the learner must find what)
docker exec hotfix-web sh -c 'sed -i "s/nginx/nginx HOTFIXED/" /usr/share/nginx/html/index.html'
docker exec hotfix-web sh -c 'echo "manual patch note" > /root/hotfix.txt'
docker exec hotfix-web sh -c 'rm -f /var/log/nginx/error.log'

exit 0
