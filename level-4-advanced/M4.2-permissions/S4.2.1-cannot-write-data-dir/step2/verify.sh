#!/bin/bash
# step2/verify.sh — uid 1000 can now write; ownership is 1000.

set -e

OUT=$(docker run --rm --user 1000 -v s421-data:/data alpine:3.19 sh -c 'cat /data/store/order.txt 2>&1' || true)
echo "$OUT" | grep -q "save" || {
  echo "FAIL: uid 1000 still cannot read/write /data/store."
  echo "      Fix: docker run --rm -v s421-data:/data alpine:3.19 chown -R 1000:1000 /data"
  exit 1
}

OWN=$(docker run --rm -v s421-data:/data alpine:3.19 stat -c '%u' /data/store 2>/dev/null || true)
[ "$OWN" = "1000" ] || {
  echo "FAIL: /data/store is owned by uid $OWN, not 1000."
  exit 1
}

echo "PASS: Ownership fixed at the source. The app can write without being root."
exit 0
