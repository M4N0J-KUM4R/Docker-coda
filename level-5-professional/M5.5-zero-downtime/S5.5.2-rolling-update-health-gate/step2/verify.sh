#!/bin/bash
# step2/verify.sh — the broken container reports unhealthy.
set -e
STATUS=$(docker inspect -f '{{.State.Health.Status}}' s552-bad 2>/dev/null || echo missing)
if [ "$STATUS" != "unhealthy" ]; then
  echo "FAIL: s552-bad is not unhealthy (status: $STATUS)." >&2
  echo "      Run: docker run -d --name s552-bad --network s552-net s552-web:broken  and wait ~8 seconds." >&2
  exit 1
fi
echo "PASS: The broken build is caught — unhealthy. It must not get traffic."
exit 0
