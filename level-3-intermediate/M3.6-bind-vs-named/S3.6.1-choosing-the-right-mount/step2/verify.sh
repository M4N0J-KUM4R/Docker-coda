#!/bin/bash
# step2/verify.sh — the named volume exists and holds the data.

set -e

docker volume inspect s361-vol >/dev/null 2>&1 || {
  echo "FAIL: No volume s361-vol."
  echo "      Run: docker volume create s361-vol"
  exit 1
}

OUT=$(docker run --rm -v s361-vol:/data alpine:3.19 cat /data/inside.txt 2>&1 || true)
echo "$OUT" | grep -q "volume data" || {
  echo "FAIL: The volume is empty."
  echo "      Run: docker run --rm -v s361-vol:/data alpine:3.19 sh -c 'echo \"volume data\" > /data/inside.txt'"
  exit 1
}

echo "PASS: Docker-managed storage, container-proof and permission-sane."
exit 0
