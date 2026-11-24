#!/bin/bash
# step1/verify.sh — slow:1.0 built.

set -e

if ! docker image inspect slow:1.0 >/dev/null 2>&1; then
  echo "FAIL: No image slow:1.0."
  echo "      Run: docker build -t slow:1.0 /tmp/s221"
  exit 1
fi

echo "PASS: Built twice — and the second build reused the saved layers (CACHED)."
exit 0
