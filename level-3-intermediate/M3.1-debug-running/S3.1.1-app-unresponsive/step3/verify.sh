#!/bin/bash
# step3/verify.sh — app still unresponsive (learner diagnosed, not "fixed" by luck).

set -e

ANSWER=$(curl -s --max-time 3 http://127.0.0.1:18080 || true)
if [ -n "$ANSWER" ]; then
  echo "UNEXPECTED: The app now answers — the setup changed. Re-run scenario setup."
  exit 1
fi

STATE=$(docker inspect -f '{{.State.Running}}' shop-api 2>/dev/null || true)
[ "$STATE" = "true" ] || { echo "FAIL: shop-api is gone. Re-run scenario setup." >&2; exit 1; }

echo "PASS: Confirmed alive-but-not-serving. Diagnosis: app stuck before binding the port."
exit 0
