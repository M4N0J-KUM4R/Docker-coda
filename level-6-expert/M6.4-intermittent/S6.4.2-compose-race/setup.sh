#!/bin/bash
# setup.sh — S6.4.2 "The Compose Stack Comes Up Fine 80% of the Time. Find the Race."
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

cd /tmp && docker compose -p s642 -f /tmp/s642/docker-compose.yml down --remove-orphans >/dev/null 2>&1 || true

rm -rf /tmp/s642
mkdir -p /tmp/s642
cat > /tmp/s642/docker-compose.yml <<'INNEREOF'
services:
  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_PASSWORD: placeholder-not-a-secret
    # the real db takes a few seconds to accept connections after it starts

  web:
    image: busybox:latest
    command: sh -c 'echo connecting...; nc -z db 5432 && echo DB READY || { echo DB NOT READY; exit 1; }; sleep 3600'
    depends_on:
      - db
INNEREOF
echo "Lab ready. The flaky stack lives at /tmp/s642/docker-compose.yml."
exit 0
