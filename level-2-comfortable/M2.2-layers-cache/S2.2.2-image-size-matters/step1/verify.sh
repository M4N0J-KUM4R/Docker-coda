#!/bin/bash
# step1/verify.sh — fat:1.0 built.

set -e

if ! docker image inspect fat:1.0 >/dev/null 2>&1; then
  echo "FAIL: No image fat:1.0."
  echo "      Run: docker build -t fat:1.0 /tmp/s222"
  exit 1
fi

echo "PASS: Built. Now go find where those megabytes went."
exit 0
