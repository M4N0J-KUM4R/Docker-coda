#!/bin/bash
# setup.sh — Scenario S4.1.1 "The Deployment Worked Yesterday and Fails Today"
# Idempotent. Simulates a production that deploys from a moving tag.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true

# "Friday": the good version, tagged latest (simulating a registry's moving tag)
docker rm -f prod-shop 2>/dev/null || true
# "Friday" state: the tag shop-api:latest points at alpine:3.19 (it will drift later, in step 1)
docker tag alpine:3.19 shop-api:latest 2>/dev/null || true
echo "note: in this lab, shop-api:latest plays the role of a registry tag that can move"

exit 0
