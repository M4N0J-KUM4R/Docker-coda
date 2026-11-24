#!/bin/bash
# step1/verify.sh — dead containers still exist to be found.
set -e
DEAD=$(docker ps -a --filter name=s581-dead --format '{{.Names}}' | wc -l)
if [ "$DEAD" -lt 2 ]; then
  echo "FAIL: The lab's dead containers are gone already — run setup.sh again, THEN measure (do not clean yet)." >&2
  exit 1
fi
echo "PASS: You measured the waste — dead containers, big volumes, old images."
exit 0
