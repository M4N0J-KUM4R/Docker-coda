#!/bin/bash
# step3/verify.sh — the junk is gone and space was reclaimed.
set -e
DEAD=$(docker ps -a --filter name=s581-dead --format '{{.Names}}' | wc -l)
if [ "$DEAD" -ne 0 ]; then
  echo "FAIL: The dead containers are still here." >&2
  echo "      Remove them: docker rm s581-dead1 s581-dead2 (or docker container prune -f)" >&2
  exit 1
fi
if docker volume ls -q --filter name=s581-old-data | grep -q s581-old-data; then
  echo "FAIL: The unused volume s581-old-data still exists." >&2
  echo "      Remove it: docker volume rm s581-old-data" >&2
  exit 1
fi
echo "PASS: Waste removed. Same apps, less disk, lower bill."
exit 0
