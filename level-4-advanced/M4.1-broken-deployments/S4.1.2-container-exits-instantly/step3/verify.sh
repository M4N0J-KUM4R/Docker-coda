#!/bin/bash
# step3/verify.sh — the fixed container is still running.

set -e

S=$(docker inspect -f '{{.State.Running}}' fixed 2>/dev/null || true)
[ "$S" = "true" ] || {
  echo "FAIL: 'fixed' is not running."
  echo "      Rebuild crash-c with a working ENTRYPOINT and: docker run -d --name fixed crash-c"
  exit 1
}

echo "PASS: Typo fixed, container stays up. All three classic causes are now in your catalogue."
exit 0
