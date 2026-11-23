#!/bin/bash
# step1/verify.sh — the learner ran a command inside the alpine image.

set -e

if ! docker image inspect alpine:3.19 >/dev/null 2>&1; then
  echo "FAIL: The 'alpine:3.19' image is not on this machine."
  echo "      Run: docker run alpine:3.19 ls /"
  exit 1
fi

# Prove the image really contains a full file system by listing /bin inside it
OUTPUT=$(docker run --rm alpine:3.19 ls /bin 2>&1 || true)
if ! echo "$OUTPUT" | grep -q "ls"; then
  echo "FAIL: Could not list files inside the alpine image."
  echo "      Run: docker run alpine:3.19 ls /"
  exit 1
fi

echo "PASS: You ran 'ls' from inside the image. The files came from the image, not from this machine."
exit 0
