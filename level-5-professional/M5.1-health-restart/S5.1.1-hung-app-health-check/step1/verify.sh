#!/bin/bash
# step1/verify.sh — the app runs, but Docker has no way to test it.
set -e

if [ "$(docker inspect -f '{{.State.Running}}' s511-app 2>/dev/null || true)" != "true" ]; then
  echo "FAIL: s511-app is not running."
  echo "      Run the docker run command from step 1."
  exit 1
fi
echo "PASS: The app is running. Docker says 'Up' — but 'Up' only means the process is alive."
exit 0
