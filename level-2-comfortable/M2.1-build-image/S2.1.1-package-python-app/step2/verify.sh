#!/bin/bash
# step2/verify.sh — the image myapp:1.0 exists.

set -e

if ! docker image inspect myapp:1.0 >/dev/null 2>&1; then
  echo "FAIL: No image called myapp:1.0."
  echo "      Run: docker build -t myapp:1.0 /tmp/s211-app"
  exit 1
fi

echo "PASS: myapp:1.0 exists — you built your first image."
exit 0
