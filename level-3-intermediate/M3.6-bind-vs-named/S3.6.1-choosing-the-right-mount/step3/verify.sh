#!/bin/bash
# step3/verify.sh — audit view works; cleanup done.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -x with-vol || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: with-vol still present. Clean up: docker rm -f with-vol"
  exit 1
fi

echo "PASS: Bind what you edit, volume what accumulates, :ro what must not change."
exit 0
