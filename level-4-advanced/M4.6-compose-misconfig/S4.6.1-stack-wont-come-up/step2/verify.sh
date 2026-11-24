#!/bin/bash
# step2/verify.sh — no typo'd image remains in the file.

set -e

grep -q "alpine-typo" /tmp/s461/compose.yaml && {
  echo "FAIL: The typo'd image is still referenced."
  echo "      Run: sed -i 's/nginx:alpine-typo/nginx:alpine/' /tmp/s461/compose.yaml"
  exit 1
}

echo "PASS: Image reference fixed. One bug left — the healthcheck."
exit 0
