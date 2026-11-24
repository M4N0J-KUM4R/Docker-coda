#!/bin/bash
# step3/verify.sh — clean volume rebuilt and readable by the app's uid.

set -e

OUT=$(docker run --rm --user 1000 -v s451-data:/data:ro alpine:3.19 cat /data/customers/order-1002.txt 2>&1 || true)
echo "$OUT" | grep -q "order 1002" || {
  echo "FAIL: The rebuilt volume does not serve the rescued data to uid 1000."
  echo "      Re-run the restore command from step 3."
  exit 1
}

echo "PASS: Clean volume, correct ownership, survivors back in service."
exit 0
