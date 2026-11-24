#!/bin/bash
# step1/verify.sh — env-app:1.0 exists with ENV defaults.

set -e

if ! docker image inspect env-app:1.0 >/dev/null 2>&1; then
  echo "FAIL: No image env-app:1.0."
  echo "      Run: docker build -t env-app:1.0 /tmp/s231"
  exit 1
fi

OUT=$(docker run --rm env-app:1.0 2>&1 || true)
if ! echo "$OUT" | grep -q "mode=development"; then
  echo "FAIL: The default APP_MODE did not reach the app."
  echo "      The Dockerfile needs: ENV APP_MODE=development"
  exit 1
fi

echo "PASS: Defaults live in the image via ENV; no -e needed for the common case."
exit 0
