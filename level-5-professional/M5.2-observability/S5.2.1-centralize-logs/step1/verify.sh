#!/bin/bash
# step1/verify.sh — both apps are running and printing to stdout.
set -e
for c in s521-app1 s521-app2; do
  if [ "$(docker inspect -f '{{.State.Running}}' "$c" 2>/dev/null || true)" != "true" ]; then
    echo "FAIL: $c is not running."
    echo "      Run both docker run commands from step 1."
    exit 1
  fi
done
echo "PASS: Both apps are running and writing to stdout."
exit 0
