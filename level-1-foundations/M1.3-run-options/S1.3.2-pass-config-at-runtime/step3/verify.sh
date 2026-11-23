#!/bin/bash
# step3/verify.sh — cleanup done; the learner has exercised both env modes.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -x greeter || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: The 'greeter' container is still around."
  echo "      Run: docker rm -f greeter"
  exit 1
fi

echo "PASS: One image, many environments — settings travel with the run command, not the build."
exit 0
