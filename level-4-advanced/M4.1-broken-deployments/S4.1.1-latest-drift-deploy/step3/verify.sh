#!/bin/bash
# step3/verify.sh — pinned tags exist with digest-level certainty.

set -e

docker image inspect shop-api:3.19 >/dev/null 2>&1 || {
  echo "FAIL: No version-pinned tag shop-api:3.19."
  echo "      Run: docker tag alpine:3.19 shop-api:3.19"
  exit 1
}

docker image inspect shop-api:pinned >/dev/null 2>&1 || {
  echo "FAIL: No digest-locked tag shop-api:pinned."
  exit 1
}

# The pinned tag must carry a real registry digest (content-addressed lock)
D=$(docker image inspect shop-api:pinned --format '{{index .RepoDigests 0}}' 2>/dev/null || true)
echo "$D" | grep -q "sha256:" || {
  echo "FAIL: shop-api:pinned has no registry digest — pull alpine:3.19 from a registry first."
  exit 1
}

echo "PASS: Version tag + digest lock in place. The deploy can no longer drift silently."
exit 0
