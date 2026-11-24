#!/bin/bash
# step1/verify.sh — a /metrics page is being served from the container.
set -e
if [ "$(docker inspect -f '{{.State.Running}}' s522-app 2>/dev/null || true)" != "true" ]; then
  echo "FAIL: s522-app is not running."
  echo "      Run the docker run command from step 1."
  exit 1
fi
if ! docker exec s522-app wget -qO- http://localhost:8080/metrics 2>/dev/null | grep -q "^orders_total"; then
  echo "FAIL: The /metrics page is not answering inside the container."
  echo "      Check the httpd command — it must serve the /site folder on port 8080."
  exit 1
fi
echo "PASS: The container serves a /metrics page."
exit 0
