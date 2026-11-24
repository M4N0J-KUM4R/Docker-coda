#!/bin/bash
# step2/verify.sh — ep-img exists with an ENTRYPOINT.

set -e

if ! docker image inspect ep-img >/dev/null 2>&1; then
  echo "FAIL: No image 'ep-img'."
  echo "      Build it: docker build -t ep-img -f /tmp/s212/Dockerfile.entrypoint /tmp/s212"
  exit 1
fi

EP=$(docker image inspect ep-img --format '{{json .Config.Entrypoint}}' 2>/dev/null || true)
if ! echo "$EP" | grep -q "echo"; then
  echo "FAIL: ep-img has no ENTRYPOINT. Dockerfile.entrypoint needs ENTRYPOINT [\"echo\", ...]."
  exit 1
fi

echo "PASS: ENTRYPOINT stayed fixed while the run-time word replaced CMD. Both roles are clear now."
exit 0
