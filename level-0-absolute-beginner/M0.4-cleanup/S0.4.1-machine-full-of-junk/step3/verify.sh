#!/bin/bash
# step3/verify.sh — verify that only nginx:alpine and python:3.11-slim remain.

set -e

# Required images must exist
for img in nginx:alpine python:3.11-slim; do
  if ! docker image inspect "$img" >/dev/null 2>&1; then
    echo "FAIL: Required image '$img' is missing. Re-pull it: docker pull $img"
    exit 1
  fi
done

# Forbidden images must be gone
for img in alpine:3.19 redis:alpine busybox:latest hello-world junk:old-experiment; do
  if docker image inspect "$img" >/dev/null 2>&1; then
    echo "FAIL: Image '$img' is still on the machine. Remove it: docker rmi $img"
    exit 1
  fi
done

# Count total images. Should be exactly 2.
IMAGE_COUNT=$(docker images -q | wc -l)
if [ "$IMAGE_COUNT" -ne 2 ]; then
  echo "FAIL: Expected exactly 2 images on the machine. Found $IMAGE_COUNT:"
  docker images
  exit 1
fi

echo "PASS: Only nginx:alpine and python:3.11-slim remain. All junk images are gone."
exit 0
