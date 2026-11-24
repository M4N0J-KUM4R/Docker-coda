#!/bin/bash
# step1/verify.sh — a container named hungry exists (any state) and stats work.

set -e

docker ps -a --format '{{.Names}}' | grep -qx hungry || {
  echo "FAIL: No container 'hungry'."
  echo "      Run the docker run command from step 1."
  exit 1
}

docker stats --no-stream >/dev/null 2>&1 || {
  echo "FAIL: docker stats did not work."
  exit 1
}

echo "PASS: Unlimited container observed in docker stats. Nothing stops it yet."
exit 0
