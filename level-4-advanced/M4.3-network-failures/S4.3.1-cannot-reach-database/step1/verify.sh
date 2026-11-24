#!/bin/bash
# step1/verify.sh — web-1 and db-1 now share a network and the name resolves.

set -e

W=$(docker inspect web-1 --format '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}' 2>/dev/null || true)
D=$(docker inspect db-1 --format '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}' 2>/dev/null || true)

COMMON=$(docker network inspect shop-backend --format '{{range .Containers}}{{.Name}} {{end}}' 2>/dev/null || true)
echo "$COMMON" | grep -q web-1 || { echo "FAIL: web-1 is not on shop-backend." >&2; exit 1; }
echo "$COMMON" | grep -q db-1 || { echo "FAIL: db-1 is not on shop-backend." >&2; exit 1; }

docker exec web-1 ping -c1 -W2 db-1 >/dev/null 2>&1 || {
  echo "FAIL: web-1 still cannot resolve/reach db-1."
  exit 1
}

echo "PASS: Cause 1 fixed — shared network, name resolves. On to port and app checks."
exit 0
