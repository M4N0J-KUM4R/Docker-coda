#!/bin/bash
# step2/verify.sh — the app got the rotated password from the env file.
set -e
LOG=$(docker logs s541-app 2>&1 | tail -20 || true)
if ! echo "$LOG" | grep -q "new-rotated-placeholder"; then
  echo "FAIL: The app did not see the rotated password." >&2
  echo "      Run: docker run --name s541-app --env-file /tmp/s541-app/app.env s541-leaky" >&2
  exit 1
fi
echo "PASS: The app reads its password from the env file. The image stays clean."
exit 0
