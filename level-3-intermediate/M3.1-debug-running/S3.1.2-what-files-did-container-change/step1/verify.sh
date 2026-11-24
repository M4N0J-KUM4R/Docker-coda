#!/bin/bash
# step1/verify.sh — hotfix-web is running with the planted changes.

set -e

DIFF=$(docker diff hotfix-web 2>/dev/null || true)
if ! echo "$DIFF" | grep -q "hotfix.txt"; then
  echo "FAIL: The hotfix container is missing its changes — re-run scenario setup."
  exit 1
fi

echo "PASS: You read the container's change ledger. C/A/D — changed, added, deleted."
exit 0
