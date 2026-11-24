#!/bin/bash
# step3/verify.sh — escape 2 proven and lab cleaned.

set -e

OUT=$(docker run --rm -v s422-work:/work --user 1000 alpine:3.19 cat /work/out.txt 2>&1 || true)
if ! echo "$OUT" | grep -q "new-build"; then
  echo "FAIL: The named-volume workspace does not hold the copied data."
  echo "      Re-run the copy command from step 3."
  exit 1
fi

docker volume rm s422-work >/dev/null 2>&1 || true

echo "PASS: ro-in + volume-out + chown-once. Permission hell has a map, and you have it."
exit 0
