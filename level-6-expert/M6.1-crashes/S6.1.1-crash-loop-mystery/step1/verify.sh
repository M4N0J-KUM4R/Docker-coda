#!/bin/bash
# step1/verify.sh — the learner inspected the container state.
set -e
# the lab container must still exist (they did not delete it)
if ! docker inspect s611-payments >/dev/null 2>&1; then
  echo "FAIL: s611-payments is gone. Run setup.sh again and inspect, do not delete." >&2
  exit 1
fi
STATE=$(docker inspect -f '{{.State.Status}}' s611-payments)
if [ "$STATE" = "running" ]; then
  echo "FAIL: The container is running now? Read its state and exit code first (step 1)." >&2
  exit 1
fi
echo "PASS: Evidence collected: status and exit code. Now read what it said."
exit 0
