#!/bin/bash
# step1/verify.sh — verify the learner ran docker ps and can see the running containers.
# We check that the expected containers are actually running (this is the state we want them to see).

set -e

# Required running containers
for name in observer-nginx observer-redis observer-alpine-1 observer-alpine-2; do
  STATUS=$(docker inspect -f '{{.State.Status}}' "$name" 2>/dev/null || echo "missing")
  if [ "$STATUS" != "running" ]; then
    echo "FAIL: Container '$name' is '$STATUS'. Expected: running."
    echo "      Re-run setup.sh, or run: docker start $name"
    exit 1
  fi
done

# Verify observer-hello is stopped (this is the lesson of step 2)
HELLO_STATUS=$(docker inspect -f '{{.State.Status}}' observer-hello 2>/dev/null || echo "missing")
if [ "$HELLO_STATUS" != "exited" ] && [ "$HELLO_STATUS" != "missing" ]; then
  echo "FAIL: Container 'observer-hello' is '$HELLO_STATUS'. Expected: exited."
  exit 1
fi

echo "PASS: docker ps shows four running containers (nginx, redis, two alpines)."
echo "      observer-hello is NOT in the list — that's the next step's discovery."
exit 0
