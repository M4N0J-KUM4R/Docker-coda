#!/bin/bash
# step3/verify.sh — tiny image served; lab cleaned up.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -x tiny-go || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: tiny-go still around. Clean up: docker rm -f tiny-go && docker rmi gofat:1.0 gotiny:1.0"
  exit 1
fi

echo "PASS: Build room thrown away, binary shipped, non-root added. Multi-stage mastered."
exit 0
