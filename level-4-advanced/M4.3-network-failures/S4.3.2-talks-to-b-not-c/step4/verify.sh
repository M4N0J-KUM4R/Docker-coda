#!/bin/bash
# step4/verify.sh — lab cleaned.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^ct-[abc]$' || true)
NETS=$(docker network ls --format '{{.Name}}' | grep -E '^net-[xy]$' || true)
if [ -n "$LEFT" ] || [ -n "$NETS" ]; then
  echo "FAIL: Lab leftovers. Clean: docker rm -f ct-a ct-b ct-c && docker network rm net-x net-y"
  exit 1
fi

echo "PASS: Map-first diagnosis mastered. 'Same machine' never meant 'same network'."
exit 0
