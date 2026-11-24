#!/bin/bash
# step2/verify.sh — the container's main process is still the spinning shell.

set -e

TOP=$(docker top shop-api 2>/dev/null || true)
if ! echo "$TOP" | grep -q "sh"; then
  echo "FAIL: Could not inspect shop-api processes."
  echo "      Run: docker top shop-api"
  exit 1
fi

echo "PASS: Process inspected — alive but spinning. 'Running' does not mean 'working'."
exit 0
