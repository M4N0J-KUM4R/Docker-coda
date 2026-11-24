#!/bin/bash
# step2/verify.sh — port probing works: 5432 open on db-1 from the shared network.

set -e

OUT=$(docker run --rm --network shop-backend alpine:3.19 sh -c 'nc -z -w2 db-1 5432 && echo OPEN || echo CLOSED' 2>&1 || true)
echo "$OUT" | grep -q "OPEN" || {
  echo "FAIL: db-1:5432 is not reachable from the shop-backend network."
  echo "      Check: shared network (step 1), then the real port with docker inspect."
  exit 1
}

echo "PASS: Cause 2 audited — the true port is 5432 and it answers by name."
exit 0
