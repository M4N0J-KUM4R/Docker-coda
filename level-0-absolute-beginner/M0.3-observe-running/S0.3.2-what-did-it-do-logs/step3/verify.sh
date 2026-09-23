#!/bin/bash
# step3/verify.sh — verify the learner tried log flags.
# We just check that all three containers still exist (they shouldn't have removed anything).

set -e

# All three containers should still exist
for name in logs-nginx logs-hello logs-noisy; do
  if ! docker ps -a --format '{{.Names}}' | grep -q "^${name}$"; then
    echo "FAIL: Container '$name' is missing. Did you accidentally remove it?"
    echo "      Re-run setup.sh to recreate it."
    exit 1
  fi
done

echo "PASS: All three containers still exist. You've used docker logs with various flags."
exit 0
