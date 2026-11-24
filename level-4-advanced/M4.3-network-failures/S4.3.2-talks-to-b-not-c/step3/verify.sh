#!/bin/bash
# step3/verify.sh — A reaches C through the declared connection; map matches design.

set -e

docker exec ct-a ping -c1 -W2 ct-c >/dev/null 2>&1 || {
  echo "FAIL: A still cannot reach C."
  echo "      If A should reach C: docker network connect net-y ct-a"
  exit 1
}

NETS=$(docker inspect ct-a --format '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}')
echo "$NETS" | grep -q net-y || {
  echo "FAIL: A reaches C but not via net-y — map and reality disagree."
  exit 1
}

echo "PASS: Connection made by design, and the map proves it. Ticket closed."
exit 0
