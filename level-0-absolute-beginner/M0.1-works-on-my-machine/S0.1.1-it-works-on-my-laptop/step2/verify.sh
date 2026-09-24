#!/bin/bash
# step2/verify.sh — verify that ravis-app image was built and the app ran successfully.
# We check the END STATE, not the command history:
# 1. Dockerfile must exist (learner created it via {{exec}})
# 2. The image ravis-app must exist (built)
# 3. The image must be based on python:3.11-slim (correct Python version)
# 4. Running the image must print Ravi's expected output

set -e

# 1. Dockerfile must exist
if [ ! -f "/root/Dockerfile" ]; then
  echo "FAIL: The file /root/Dockerfile is missing."
  echo "      Click the first {{exec}} button in step 2 to create Dockerfile."
  exit 1
fi

# 2. Image must exist
if ! docker image inspect ravis-app >/dev/null 2>&1; then
  echo "FAIL: The image 'ravis-app' doesn't exist."
  echo "      Click the {{exec}} button that runs: docker build -t ravis-app ."
  exit 1
fi

# 3. Verify base image is python:3.11-slim (the whole point is correct Python version)
BASE=$(docker inspect -f '{{.Config.Image}}' ravis-app 2>/dev/null || echo "")
if [ "$BASE" != "python:3.11-slim" ]; then
  echo "FAIL: The image ravis-app was built from '$BASE', not 'python:3.11-slim'."
  echo "      Check that /root/Dockerfile starts with: FROM python:3.11-slim"
  exit 1
fi

# 4. Verify the image actually runs and produces Ravi's expected output
OUTPUT=$(docker run --rm ravis-app 2>&1 || true)

if ! echo "$OUTPUT" | grep -q "Welcome to the home page."; then
  echo "FAIL: Running the image did not produce the expected output."
  echo "      Expected 'Welcome to the home page.' but got:"
  echo "      $OUTPUT"
  exit 1
fi

if ! echo "$OUTPUT" | grep -q "Showing user 42."; then
  echo "FAIL: Output is missing 'Showing user 42.' — the match statement on users/<id> didn't work."
  echo "      This means the Python version inside the image is too old (needs 3.10+)."
  exit 1
fi

echo "PASS: The image was built from python:3.11-slim, runs, and prints Ravi's expected output."
echo "      Same app.py that failed on this machine now works perfectly inside Docker."
exit 0
