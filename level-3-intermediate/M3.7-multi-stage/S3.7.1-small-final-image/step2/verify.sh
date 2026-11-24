#!/bin/bash
# step2/verify.sh — gotiny:1.0 exists and is dramatically smaller than gofat.

set -e

if ! docker image inspect gotiny:1.0 >/dev/null 2>&1; then
  echo "FAIL: No image gotiny:1.0."
  echo "      Run: docker build -t gotiny:1.0 /tmp/s371"
  exit 1
fi

TINY=$(docker image inspect gotiny:1.0 --format '{{.Size}}')
FAT=$(docker image inspect gofat:1.0 --format '{{.Size}}')
if [ "$TINY" -ge "$FAT" ]; then
  echo "FAIL: gotiny ($TINY bytes) is not smaller than gofat ($FAT bytes)."
  echo "      Does the final stage start from alpine:3.19 and copy only the binary?"
  exit 1
fi

echo "PASS: Multi-stage works — compiler stayed behind, binary shipped alone."
exit 0
