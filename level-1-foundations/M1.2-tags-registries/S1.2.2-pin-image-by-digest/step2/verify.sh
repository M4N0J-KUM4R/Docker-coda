#!/bin/bash
# step2/verify.sh — alpine:3.19 has a registry digest.

set -e

D=$(docker image inspect alpine:3.19 --format '{{json .RepoDigests}}' 2>/dev/null || true)
if [ -z "$D" ] || [ "$D" = "null" ] || [ "$D" = "[]" ]; then
  echo "FAIL: No digest on alpine:3.19 — pull it from a registry first:"
  echo "      docker pull alpine:3.19"
  exit 1
fi

echo "PASS: You read the digest — the unchangeable fingerprint of the exact files."
exit 0
