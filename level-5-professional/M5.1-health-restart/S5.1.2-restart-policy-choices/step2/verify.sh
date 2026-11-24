#!/bin/bash
# step2/verify.sh — the failing worker is being retried.
set -e

rc=$(docker inspect -f '{{.RestartCount}}' s512-worker 2>/dev/null || echo 0)
if [ "$rc" = "0" ]; then
  echo "FAIL: s512-worker has not restarted yet."
  echo "      Run it with --restart on-failure like in step 2, wait a few seconds, and check again."
  exit 1
fi
echo "PASS: The failing worker keeps getting retried (restart count: $rc)."
exit 0
