#!/bin/bash
# step1/verify.sh — the writer container exists and is running.

set -e

STATE=$(docker inspect -f '{{.State.Running}}' writer 2>/dev/null || true)
if [ "$STATE" != "true" ]; then
  echo "FAIL: No running container named 'writer'."
  echo "      Run: docker run -dit --name writer alpine:3.19 sh"
  exit 1
fi

echo "PASS: The 'writer' container is running."
exit 0
