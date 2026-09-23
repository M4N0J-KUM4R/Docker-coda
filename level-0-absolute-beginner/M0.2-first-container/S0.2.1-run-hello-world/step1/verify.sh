#!/bin/bash
# step1/verify.sh — verify the hello-world image was pulled and the container ran.
# We check the END STATE: the image exists locally and produced the expected output.

set -e

# 1. hello-world image must exist locally (proves the pull happened)
if ! docker image inspect hello-world >/dev/null 2>&1; then
  echo "FAIL: The 'hello-world' image is not on this machine."
  echo "      Run: docker run hello-world"
  echo "      (Docker will pull it automatically on first run.)"
  exit 1
fi

# 2. Running the image must produce the expected output
OUTPUT=$(docker run hello-world 2>&1 || true)
if ! echo "$OUTPUT" | grep -q "Hello from Docker"; then
  echo "FAIL: Running 'docker run hello-world' did not produce the expected welcome message."
  echo "      Got:"
  echo "$OUTPUT"
  exit 1
fi

echo "PASS: The hello-world image was pulled from Docker Hub and ran successfully."
exit 0
