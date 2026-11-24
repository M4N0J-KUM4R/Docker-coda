#!/bin/bash
# step1/verify.sh — image built, registry running and empty.
set -e
if ! docker image inspect s571-app >/dev/null 2>&1; then
  echo "FAIL: The image s571-app does not exist." >&2
  echo "      Run: cd /tmp/s571-app && docker build -t s571-app ." >&2
  exit 1
fi
if ! docker ps --filter name=s571-registry --filter status=running | grep -q s571-registry; then
  echo "FAIL: The registry is not running." >&2
  echo "      Run: docker run -d --name s571-registry -p 5000:5000 registry:2" >&2
  exit 1
fi
echo "PASS: Image built, registry up. Now push to it."
exit 0
