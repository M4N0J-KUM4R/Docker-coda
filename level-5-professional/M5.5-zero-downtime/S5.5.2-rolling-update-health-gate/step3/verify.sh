#!/bin/bash
# step3/verify.sh — the gated deploy: candidate is healthy.
set -e
if ! docker ps --filter name=s552-cand --filter status=running | grep -q s552-cand; then
  echo "FAIL: The candidate container s552-cand is not running." >&2
  echo "      Run the step 3 commands: run s552-cand and wait until it is healthy." >&2
  exit 1
fi
STATUS=$(docker inspect -f '{{.State.Health.Status}}' s552-cand 2>/dev/null || echo missing)
if [ "$STATUS" != "healthy" ]; then
  echo "FAIL: s552-cand is $STATUS, not healthy. The gate must stay closed." >&2
  exit 1
fi
echo "PASS: The gate opened only after the new container reported healthy."
exit 0
