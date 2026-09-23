#!/bin/bash
# step1/verify.sh — verify the learner surveyed the environment.
# End state: nothing should have been removed yet. All 7 containers and 7 images still present.

set -e

# All 7 containers should still exist
EXPECTED_CONTAINERS="useful-web junk-experiment-1 junk-experiment-2 junk-redis-test junk-old-hello junk-failed-build junk-crashed-app"
for name in $EXPECTED_CONTAINERS; do
  if ! docker ps -a --format '{{.Names}}' | grep -q "^${name}$"; then
    echo "FAIL: Container '$name' is missing from the survey."
    echo "      Did you already start cleaning up? Re-run setup.sh to recreate the mess."
    exit 1
  fi
done

# All 7 images should still exist
EXPECTED_IMAGES="nginx:alpine python:3.11-slim alpine:3.19 redis:alpine busybox:latest hello-world junk:old-experiment"
for img in $EXPECTED_IMAGES; do
  if ! docker image inspect "$img" >/dev/null 2>&1; then
    echo "FAIL: Image '$img' is missing."
    echo "      Did you already start cleaning up? Re-run setup.sh."
    exit 1
  fi
done

echo "PASS: You surveyed the environment. 7 containers and 7 images are present."
echo "      Time to start cleaning."
exit 0
