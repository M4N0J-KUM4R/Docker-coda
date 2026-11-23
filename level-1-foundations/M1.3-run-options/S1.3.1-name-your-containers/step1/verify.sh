#!/bin/bash
# step1/verify.sh — at least two running alpine containers exist.

set -e

COUNT=$(docker ps --filter ancestor=alpine:3.19 --format '{{.Names}}' | wc -l)
if [ "$COUNT" -lt 2 ]; then
  echo "FAIL: You need at least two running alpine containers."
  echo "      Run: docker run -dit alpine:3.19 sh   (twice)"
  exit 1
fi

echo "PASS: Two anonymous containers are running — and already hard to tell apart."
exit 0
