#!/bin/bash
# step2/verify.sh — v2 was deployed and crashed.
set -e
STATE=$(docker inspect -f '{{.State.Status}}' s561-app 2>/dev/null || echo missing)
if [ "$STATE" != "exited" ]; then
  echo "FAIL: s561-app should be stopped with the broken v2 (state: $STATE)." >&2
  echo "      Run the step 2 commands: stop the old, run s561-app:v2, watch it exit." >&2
  exit 1
fi
echo "PASS: v2 is broken in production. Now roll back — the clock is running."
exit 0
