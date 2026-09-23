#!/bin/bash
# step1/verify.sh — verify the learner ran nginx in the foreground.
# We check whether my-nginx-foreground exists (running OR stopped — either proves they tried).

set -e

# Container my-nginx-foreground must exist (either running or stopped)
if ! docker ps -a --format '{{.Names}}' | grep -q '^my-nginx-foreground$'; then
  echo "FAIL: Container 'my-nginx-foreground' does not exist."
  echo "      Run: docker run --name my-nginx-foreground nginx:alpine"
  echo "      (Your terminal will get stuck — that's the lesson. Open a new tab or press Ctrl+C.)"
  exit 1
fi

# Container should have used the nginx:alpine image
IMAGE=$(docker inspect -f '{{.Config.Image}}' my-nginx-foreground 2>/dev/null || echo "")
if [ "$IMAGE" != "nginx:alpine" ]; then
  echo "FAIL: Container 'my-nginx-foreground' was created from '$IMAGE', not 'nginx:alpine'."
  exit 1
fi

echo "PASS: You ran nginx in the foreground. Your terminal got stuck because nginx doesn't exit."
echo "      This is the default behavior of docker run — it attaches to the container's output."
exit 0
