#!/bin/bash
# step2/verify.sh — site publishes 8080->80 and answers on localhost:8080.

set -e

STATE=$(docker inspect -f '{{.State.Running}}' site 2>/dev/null || true)
if [ "$STATE" != "true" ]; then
  echo "FAIL: 'site' is not running."
  echo "      Run: docker run -d --name site -p 8080:80 nginx:alpine"
  exit 1
fi

BODY=$(curl -s --max-time 5 http://localhost:8080/ || true)
if ! echo "$BODY" | grep -qi "nginx"; then
  echo "FAIL: Nothing answered on http://localhost:8080."
  echo "      Is the port mapping right? Check: docker ps   (expect 0.0.0.0:8080->80)"
  exit 1
fi

echo "PASS: Your machine's port 8080 leads to the container's port 80. The site answers."
exit 0
