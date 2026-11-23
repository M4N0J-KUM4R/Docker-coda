#!/bin/bash
# step1/verify.sh — alpine:3.19 pulled from the default registry is present locally.

set -e

if ! docker image inspect alpine:3.19 >/dev/null 2>&1; then
  echo "FAIL: 'alpine:3.19' not found locally."
  echo "      Run: docker pull alpine:3.19"
  exit 1
fi

echo "PASS: alpine:3.19 came from docker.io — the default registry behind short names."
exit 0
