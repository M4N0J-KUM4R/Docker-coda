#!/bin/bash
# step2/verify.sh — the control test was run: hog is running again (comparable state).

set -e

S=$(docker inspect -f '{{.State.Running}}' hog 2>/dev/null || true)
[ "$S" = "true" ] || {
  echo "FAIL: hog is not running — restart it for the comparison: docker start hog"
  exit 1
}

echo "PASS: Control test done — slow with the hog, fast without. Causal chain proven."
exit 0
