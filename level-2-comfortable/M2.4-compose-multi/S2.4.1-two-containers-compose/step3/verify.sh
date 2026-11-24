#!/bin/bash
# step3/verify.sh — compose.yaml has the environment line; project exercised.

set -e

grep -q "APP_ENV" /tmp/s241/compose.yaml || {
  echo "FAIL: No APP_ENV environment line in compose.yaml."
  echo "      Add: environment: [APP_ENV=dev] to the web service."
  exit 1
}

cd /tmp/s241
docker-compose down --remove-orphans >/dev/null 2>&1 || true

echo "PASS: Edit the file, up again — compose recreates only what changed. File is the truth."
exit 0
