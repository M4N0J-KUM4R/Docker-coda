#!/bin/bash
# step1/verify.sh — the fat image exists and runs.
set -e
if ! docker image inspect s531-fat >/dev/null 2>&1; then
  echo "FAIL: Image s531-fat does not exist."
  echo "      Build it: cd /tmp/s531-app && docker build -t s531-fat ."
  exit 1
fi
if ! docker run --rm s531-fat python /app/app.py 2>/dev/null | grep -q "hello"; then
  echo "FAIL: s531-fat does not run the app."
  echo "      Check the CMD in the Dockerfile at /tmp/s531-app/Dockerfile."
  exit 1
fi
echo "PASS: The fat image builds and runs — now let's shrink it."
exit 0
