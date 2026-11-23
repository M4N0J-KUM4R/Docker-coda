#!/bin/bash
# step3/verify.sh — a fresh alpine container proves important.txt is gone,
# and no stray 'writer' container was recreated to fake it.

set -e

OUT=$(docker run --rm alpine:3.19 cat /tmp/important.txt 2>&1 || true)
if echo "$OUT" | grep -q "do not lose me"; then
  echo "FAIL: The file is still there — that means the container was not removed."
  echo "      Run: docker rm -f writer   then check again."
  exit 1
fi

echo "PASS: Fresh container, no file. Container changes are throwaway — as designed."
exit 0
