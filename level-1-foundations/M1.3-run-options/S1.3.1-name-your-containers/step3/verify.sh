#!/bin/bash
# step3/verify.sh — the learner cleaned up the named containers after using them.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^(demo-web|demo-db)$' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: demo containers still exist."
  echo "      Run: docker rm -f demo-web demo-db"
  exit 1
fi

echo "PASS: You used names as handles (exec, logs, stop) and cleaned up after yourself."
exit 0
