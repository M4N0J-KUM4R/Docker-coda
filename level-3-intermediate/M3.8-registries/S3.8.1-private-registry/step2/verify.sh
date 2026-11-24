#!/bin/bash
# step2/verify.sh — the image is in the local registry.

set -e

C=$(curl -s --max-time 3 http://127.0.0.1:5000/v2/_catalog 2>&1 || true)
echo "$C" | grep -q "myteam/alpine" || {
  echo "FAIL: myteam/alpine not found in the registry."
  echo "      Run: docker tag alpine:3.19 localhost:5000/myteam/alpine:3.19 && docker push localhost:5000/myteam/alpine:3.19"
  exit 1
}

T=$(curl -s --max-time 3 http://127.0.0.1:5000/v2/myteam/alpine/tags/list 2>&1 || true)
echo "$T" | grep -q "3.19" || {
  echo "FAIL: Tag 3.19 not listed for myteam/alpine."
  exit 1
}

echo "PASS: Your image lives in your own warehouse, version-pinned."
exit 0
