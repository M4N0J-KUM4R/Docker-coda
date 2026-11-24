#!/bin/bash
# step1/verify.sh — both services running, volume declared and mounted.

set -e

cd /tmp/s252
for s in db app; do
  RUNS=$(docker-compose ps --services --status running 2>/dev/null | grep -x "$s" || true)
  [ -n "$RUNS" ] || {
    echo "FAIL: Service '$s' is not running."
    echo "      Run: docker-compose up -d"
    exit 1
  }
done

grep -q "db-data" compose.yaml || {
  echo "FAIL: No named volume db-data in compose.yaml."
  exit 1
}

echo "PASS: Web app + database + named volume, all from one file, one command."
exit 0
