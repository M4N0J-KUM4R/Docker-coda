#!/bin/bash
# step1/verify.sh — gofat:1.0 exists (the fat baseline).

set -e

if ! docker image inspect gofat:1.0 >/dev/null 2>&1; then
  echo "FAIL: No image gofat:1.0."
  echo "      Run: docker build -t gofat:1.0 /tmp/s371"
  exit 1
fi

echo "PASS: ~800MB baseline built. Remember this number."
exit 0
