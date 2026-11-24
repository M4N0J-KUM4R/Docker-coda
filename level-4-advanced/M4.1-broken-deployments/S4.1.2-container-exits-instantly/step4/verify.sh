#!/bin/bash
# step4/verify.sh — lab cleaned up.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^(fixed|crasher2)$' || true)
IMGS=$(docker images --format '{{.Repository}}' | grep -E '^crash-' || true)
if [ -n "$LEFT" ] || [ -n "$IMGS" ]; then
  echo "FAIL: Lab leftovers present."
  echo "      Clean up: docker rm -f fixed crasher2 && docker rmi crash-a crash-b crash-c"
  exit 1
fi

echo "PASS: Case closed. Exit codes 1/0/127 are now your instant diagnosis table."
exit 0
