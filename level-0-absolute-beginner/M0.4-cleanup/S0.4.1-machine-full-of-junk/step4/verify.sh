#!/bin/bash
# step4/verify.sh — verify the machine is truly clean.
# End state: 0 containers, exactly 2 images (nginx:alpine, python:3.11-slim), no dangling resources.

set -e

# 1. No containers at all
CONTAINER_COUNT=$(docker ps -aq | wc -l)
if [ "$CONTAINER_COUNT" -ne 0 ]; then
  echo "FAIL: There are still $CONTAINER_COUNT container(s)."
  echo "      Run: docker rm -f \$(docker ps -aq)"
  exit 1
fi

# 2. Exactly 2 images (nginx:alpine and python:3.11-slim)
IMAGE_COUNT=$(docker images -q | wc -l)
if [ "$IMAGE_COUNT" -ne 2 ]; then
  echo "FAIL: Expected exactly 2 images. Found $IMAGE_COUNT:"
  docker images
  echo "      Run: docker rmi <unwanted-image> for each, then: docker system prune -f"
  exit 1
fi

for img in nginx:alpine python:3.11-slim; do
  if ! docker image inspect "$img" >/dev/null 2>&1; then
    echo "FAIL: Required image '$img' is missing."
    exit 1
  fi
done

# 3. No dangling images
DANGLING_COUNT=$(docker images -f "dangling=true" -q | wc -l)
if [ "$DANGLING_COUNT" -ne 0 ]; then
  echo "FAIL: There are $DANGLING_COUNT dangling image(s)."
  echo "      Run: docker image prune -f"
  exit 1
fi

echo "PASS: The machine is clean."
echo "      - 0 containers"
echo "      - 2 images (nginx:alpine, python:3.11-slim)"
echo "      - 0 dangling images"
echo "      You've completed the Level 0 capstone."
exit 0
