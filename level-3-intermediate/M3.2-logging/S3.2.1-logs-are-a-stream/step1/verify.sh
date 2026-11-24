#!/bin/bash
# step1/verify.sh — both containers running; the learner saw the trapped log.

set -e

for c in logs-good logs-bad; do
  S=$(docker inspect -f '{{.State.Running}}' $c 2>/dev/null || true)
  [ "$S" = "true" ] || { echo "FAIL: $c is not running. Re-run scenario setup." >&2; exit 1; }
done

echo "PASS: Same app, two habits — stdout reaches the world, a file reaches nobody."
exit 0
