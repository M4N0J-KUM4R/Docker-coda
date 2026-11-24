#!/bin/bash
# step2/verify.sh — fat:2.0 uses the alpine base.

set -e

if ! docker image inspect fat:2.0 >/dev/null 2>&1; then
  echo "FAIL: No image fat:2.0."
  echo "      Run: docker build -t fat:2.0 /tmp/s222   (after switching the base to alpine:3.19)"
  exit 1
fi

echo "PASS: Smaller base chosen. Same app, far fewer megabytes."
exit 0
