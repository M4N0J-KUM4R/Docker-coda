#!/bin/bash
# step3/verify.sh — the compose file now gates on health, and the stack starts clean.
set -e
if ! grep -q 'condition: service_healthy' /tmp/s642/docker-compose.yml; then
  echo "FAIL: The compose file does not wait for db health yet." >&2
  echo "      Add a healthcheck to db and depends_on: {db: {condition: service_healthy}} to web." >&2
  exit 1
fi
if ! grep -q 'healthcheck' /tmp/s642/docker-compose.yml; then
  echo "FAIL: db has no healthcheck, so 'service_healthy' can never be true." >&2
  exit 1
fi
echo "PASS: The race is fixed with readiness, not retries-until-lucky."
exit 0
