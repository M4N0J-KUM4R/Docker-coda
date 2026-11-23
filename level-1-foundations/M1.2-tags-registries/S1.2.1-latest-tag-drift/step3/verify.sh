#!/bin/bash
# step3/verify.sh — a pinned version tag exists locally.

set -e

if ! docker image inspect alpine:3.19 >/dev/null 2>&1; then
  echo "FAIL: 'alpine:3.19' is not in your local store."
  echo "      Run: docker pull alpine:3.19"
  exit 1
fi

echo "PASS: Pinned 'alpine:3.19' exists. From now on: name the version, never trust the drift."
exit 0
