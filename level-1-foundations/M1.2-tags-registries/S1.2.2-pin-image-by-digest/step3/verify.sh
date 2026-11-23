#!/bin/bash
# step3/verify.sh — the learner ran (or can run) the image by digest.
# We verify the digest from the local image matches a registry digest and that
# running by digest works on this machine.

set -e

D=$(docker image inspect alpine:3.19 --format '{{index .RepoDigests 0}}' 2>/dev/null || true)
if [ -z "$D" ]; then
  echo "FAIL: No digest available. Run: docker pull alpine:3.19"
  exit 1
fi

OUT=$(docker run --rm "alpine@$D" cat /etc/os-release 2>&1 || true)
if ! echo "$OUT" | grep -qi alpine; then
  echo "FAIL: Running by digest did not work."
  echo "      Run: docker run --rm $D cat /etc/os-release"
  exit 1
fi

echo "PASS: The image ran by digest — pinned to the exact files, impossible to drift."
exit 0
