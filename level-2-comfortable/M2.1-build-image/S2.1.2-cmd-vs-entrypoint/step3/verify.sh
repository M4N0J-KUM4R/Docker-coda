#!/bin/bash
# step3/verify.sh — understanding step; images cleaned up.

set -e

LEFT=$(docker images --format '{{.Repository}}' | grep -E '^(cmd-img|ep-img)$' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: Test images still present."
  echo "      Run: docker rmi cmd-img ep-img"
  exit 1
fi

echo "PASS: CMD = replaceable default. ENTRYPOINT = fixed command with CMD as arguments. You know which to pick."
exit 0
