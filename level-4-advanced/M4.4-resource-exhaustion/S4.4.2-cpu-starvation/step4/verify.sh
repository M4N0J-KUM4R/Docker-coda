#!/bin/bash
# step4/verify.sh — lab cleaned.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^(hog|site-api|site-worker)$' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: Lab containers still present. Clean: docker rm -f hog site-api site-worker"
  exit 1
fi

echo "PASS: CPU starvation incident closed — measure, control, cap, prevent."
exit 0
