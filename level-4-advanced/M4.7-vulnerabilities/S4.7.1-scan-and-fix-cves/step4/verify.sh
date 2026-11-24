#!/bin/bash
# step4/verify.sh — lab cleaned.

set -e

LEFT=$(docker images --format '{{.Repository}}' | grep -x 'legacy-app' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: Lab images still present. Clean: docker rmi legacy-app:1.0 legacy-app:2.0"
  exit 1
fi

echo "PASS: Level 4 complete — eight incident classes, one discipline: evidence, cause, fix, prevention."
exit 0
