#!/bin/bash
# step4/verify.sh — postmortem written (or recited); lab cleaned.

set -e

if [ -f /tmp/postmortem.txt ]; then
  grep -qi "pin" /tmp/postmortem.txt || {
    echo "FAIL: The postmortem should name the fix (pinning)."
    exit 1
  }
fi

LEFT=$(docker images --format '{{.Repository}}' | grep -x 'shop-api' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: shop-api images still around."
  echo "      Clean up: docker rmi shop-api:latest shop-api:3.19 shop-api:pinned"
  exit 1
fi

echo "PASS: Incident closed with a postmortem. Drift deploys will not surprise you again."
exit 0
