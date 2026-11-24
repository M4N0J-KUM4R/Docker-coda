#!/bin/bash
# setup.sh — Scenario S4.6.1 "The Stack Won't Come Up"
# Idempotent. Provides a compose file with three planted bugs.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker-compose version >/dev/null 2>&1 || { echo "FAIL: docker-compose not available." >&2; exit 1; }

docker pull nginx:alpine >/dev/null 2>&1 || true
docker pull alpine:3.19 >/dev/null 2>&1 || true

mkdir -p /tmp/s461
docker-compose -p s461 down --remove-orphans >/dev/null 2>&1 || true

# A squatter on port 8085 (the "port taken" bug's partner in crime)
docker rm -f s461-squatter >/dev/null 2>&1 || true
docker run -d --name s461-squatter -p 8085:80 nginx:alpine >/dev/null

# The broken compose file (learner fixes it)
cat > /tmp/s461/compose.yaml <<'EOF'
services:
  web:
    image: nginx:alpine
    ports:
      - "8085:80"
  db:
    image: alpine:3.19
    command: sh -c "sleep 1000"
    healthcheck:
      test: ["CMD-SHELL", "test -f /tmp/never"]
      interval: 2s
      retries: 1
  worker:
    image: nginx:alpine-typo
    depends_on:
      db:
        condition: service_healthy
EOF

exit 0
