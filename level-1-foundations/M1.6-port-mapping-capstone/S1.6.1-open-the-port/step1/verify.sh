#!/bin/bash
# step1/verify.sh — weblocked is running WITHOUT a published port.

set -e

STATE=$(docker inspect -f '{{.State.Running}}' weblocked 2>/dev/null || true)
if [ "$STATE" != "true" ]; then
  echo "FAIL: 'weblocked' is not running."
  echo "      Run: docker run -d --name weblocked nginx:alpine"
  exit 1
fi

PUBLISHED=$(docker inspect -f '{{json .NetworkSettings.Ports}}' weblocked | grep -o '"HostIp"' || true)
if [ -n "$PUBLISHED" ]; then
  echo "FAIL: weblocked already has a published port. For step 1 it must be plain:"
  echo "      docker rm -f weblocked && docker run -d --name weblocked nginx:alpine"
  exit 1
fi

echo "PASS: The server runs, but no door leads to it from your machine. Time to open one."
exit 0
