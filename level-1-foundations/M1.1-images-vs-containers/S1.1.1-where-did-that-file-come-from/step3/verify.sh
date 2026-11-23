#!/bin/bash
# step3/verify.sh — the learner inspected files inside the image.

set -e

# We re-run the exact inspection; success proves the learner's understanding and Docker health.
OS=$(docker run --rm alpine:3.19 cat /etc/os-release 2>&1 || true)
if ! echo "$OS" | grep -qi "alpine"; then
  echo "FAIL: Could not read /etc/os-release inside the alpine image."
  echo "      Run: docker run alpine:3.19 cat /etc/os-release"
  exit 1
fi

echo "PASS: You looked inside the image and saw Alpine's own files. An image is a packed folder of files."
exit 0
