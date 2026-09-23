#!/bin/bash
# step2/verify.sh — verify the learner ran docker images and docker ps -a.
# We don't check the command history — we check that they can identify
# the image and at least one stopped container from hello-world.

set -e

# 1. hello-world image still exists locally
if ! docker image inspect hello-world >/dev/null 2>&1; then
  echo "FAIL: The 'hello-world' image is gone. Did you delete it?"
  echo "      Re-pull it: docker pull hello-world"
  exit 1
fi

# 2. There must be at least one stopped container from hello-world
#    (this proves the learner actually ran `docker run hello-world` at some point)
CONTAINER_COUNT=$(docker ps -a --filter "ancestor=hello-world" --format '{{.ID}}' | wc -l)
if [ "$CONTAINER_COUNT" -lt 1 ]; then
  echo "FAIL: No containers from the 'hello-world' image exist (running or stopped)."
  echo "      Run: docker run hello-world"
  echo "      Then run: docker ps -a"
  exit 1
fi

echo "PASS: Image 'hello-world' exists locally, and at least one container was created from it."
echo "      The image is the photograph; the containers are prints from that photograph."
exit 0
