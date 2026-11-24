#!/bin/bash
# step3/verify.sh — lab cleaned up.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -x s251-web || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: The s251-web container is still around."
  echo "      Run: docker rm -f s251-web && docker network rm s251net othernet"
  exit 1
fi

echo "PASS: Networks are walls with a name book inside. Same wall = reachable, other wall = invisible."
exit 0
