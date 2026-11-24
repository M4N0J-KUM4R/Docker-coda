#!/bin/bash
# step1/verify.sh — the denial is reproduced: uid 1000 cannot write to the root-owned dir.

set -e

OUT=$(docker run --rm --user 1000 -v s421-data:/data alpine:3.19 sh -c 'echo save > /data/store/order.txt 2>&1' || true)
echo "$OUT" | grep -qi "permission denied" || {
  echo "UNEXPECTED: The write succeeded — the fixture changed. Re-run scenario setup."
  exit 1
}

echo "PASS: Reproduced. uid 1000 vs root-owned dir — the two worlds disagree."
exit 0
