#!/bin/bash
# step2/verify.sh — the image is in the local store.

set -e

if ! docker image inspect alpine:3.19 >/dev/null 2>&1; then
  echo "FAIL: 'alpine:3.19' is not in your local image store."
  echo "      Run: docker images   (and first: docker pull alpine:3.19 if missing)"
  exit 1
fi

echo "PASS: alpine:3.19 is in your local image store. You saw it with 'docker images'."
exit 0
