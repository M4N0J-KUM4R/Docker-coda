#!/bin/bash
# step2/verify.sh — Docker tests the app, and the app is healthy.
set -e

st=$(docker inspect -f '{{.State.Health.Status}}' s511-app 2>/dev/null || true)
if [ "$st" != "healthy" ]; then
  echo "FAIL: s511-app is not healthy (status: ${st:-no health check found})."
  echo "      Run the container with --health-cmd=\"test -f /app-ready\" like in step 2, then wait 5 seconds."
  exit 1
fi
echo "PASS: Docker checks the app every few seconds and it reports healthy."
exit 0
