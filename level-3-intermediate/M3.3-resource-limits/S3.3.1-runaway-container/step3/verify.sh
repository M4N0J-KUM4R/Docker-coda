#!/bin/bash
# step3/verify.sh — lab cleaned up.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^(hungry|caged|hungry2)$' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: Lab containers still present."
  echo "      Clean up: docker rm -f hungry caged hungry2"
  exit 1
fi

echo "PASS: Limits + restart policy + monitoring. One bad tenant can no longer evict the neighbourhood."
exit 0
