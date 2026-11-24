#!/bin/bash
# step1/verify.sh — the good container reports healthy.
set -e
STATUS=$(docker inspect -f '{{.State.Health.Status}}' s552-good 2>/dev/null || echo missing)
if [ "$STATUS" != "healthy" ]; then
  echo "FAIL: s552-good is not healthy (status: $STATUS)." >&2
  echo "      Run the container from step 1 and wait ~6 seconds for the first check." >&2
  exit 1
fi
echo "PASS: Docker now KNOWS the app works — the container reports healthy."
exit 0
