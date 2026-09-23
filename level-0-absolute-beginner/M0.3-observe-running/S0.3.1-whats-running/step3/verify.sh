#!/bin/bash
# step3/verify.sh — verify the learner tried filters.
# End state: all the original containers still exist (they shouldn't have removed anything yet).

set -e

# All five containers should still exist
for name in observer-nginx observer-redis observer-alpine-1 observer-alpine-2 observer-hello; do
  if ! docker ps -a --format '{{.Names}}' | grep -q "^${name}$"; then
    echo "FAIL: Container '$name' is missing. Did you accidentally remove it?"
    echo "      Re-run setup.sh to recreate it."
    exit 1
  fi
done

# The four non-hello containers should still be running
for name in observer-nginx observer-redis observer-alpine-1 observer-alpine-2; do
  STATUS=$(docker inspect -f '{{.State.Status}}' "$name" 2>/dev/null || echo "missing")
  if [ "$STATUS" != "running" ]; then
    echo "FAIL: Container '$name' is '$STATUS'. Expected: running."
    echo "      Run: docker start $name"
    exit 1
  fi
done

echo "PASS: All five containers still exist (4 running, 1 stopped)."
echo "      You're ready to clean them up in the next step."
exit 0
