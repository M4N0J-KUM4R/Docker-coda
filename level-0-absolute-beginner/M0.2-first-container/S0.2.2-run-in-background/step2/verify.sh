#!/bin/bash
# step2/verify.sh — verify the learner started a detached nginx container.

set -e

# Container my-nginx-background must exist
if ! docker ps -a --format '{{.Names}}' | grep -q '^my-nginx-background$'; then
  echo "FAIL: Container 'my-nginx-background' does not exist."
  echo "      Run: docker run -d --name my-nginx-background nginx:alpine"
  exit 1
fi

# Container must be running (the -d flag should have kept it running in the background)
STATUS=$(docker inspect -f '{{.State.Status}}' my-nginx-background 2>/dev/null || echo "")
if [ "$STATUS" != "running" ]; then
  echo "FAIL: Container 'my-nginx-background' exists but is '$STATUS', not 'running'."
  echo "      The -d flag should have left it running in the background."
  echo "      Try: docker start my-nginx-background"
  exit 1
fi

# Verify it was started with -d (detached mode). We can check this indirectly:
# a detached container doesn't have a TTY attached.
TTY=$(docker inspect -f '{{.Config.Tty}}' my-nginx-background 2>/dev/null || echo "")
if [ "$TTY" != "false" ]; then
  echo "FAIL: Container 'my-nginx-background' has a TTY attached — that means it wasn't started with -d properly."
  echo "      Make sure you used: docker run -d --name my-nginx-background nginx:alpine"
  exit 1
fi

echo "PASS: Container 'my-nginx-background' is running in the background (detached mode)."
echo "      Your shell is back. nginx is doing its job."
exit 0
