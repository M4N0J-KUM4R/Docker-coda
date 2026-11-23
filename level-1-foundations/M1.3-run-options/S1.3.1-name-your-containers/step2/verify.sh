#!/bin/bash
# step2/verify.sh — demo-web and demo-db exist with the right image.

set -e

for n in demo-web demo-db; do
  IMG=$(docker inspect -f '{{.Config.Image}}' "$n" 2>/dev/null || true)
  if [ "$IMG" != "alpine:3.19" ]; then
    echo "FAIL: No container named '$n' running alpine:3.19."
    echo "      Run: docker run -dit --name $n alpine:3.19 sh"
    exit 1
  fi
done

echo "PASS: demo-web and demo-db are running with clear names."
exit 0
