#!/bin/bash
# step2/verify.sh — DNS by container name works on the private network.

set -e

OUT=$(docker run --rm --network s251net alpine:3.19 nslookup s251-web 2>&1 || true)
if ! echo "$OUT" | grep -qE 'Address'; then
  echo "FAIL: Name lookup for s251-web failed."
  echo "      Run: docker run --rm --network s251net alpine:3.19 nslookup s251-web"
  exit 1
fi

echo "PASS: Names resolve to addresses inside the network. Apps use names; IPs are Docker's business."
exit 0
