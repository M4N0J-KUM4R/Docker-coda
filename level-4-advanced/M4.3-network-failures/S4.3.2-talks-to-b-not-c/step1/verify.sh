#!/bin/bash
# step1/verify.sh — A can ping B but not C (asymmetry reproduced).

set -e

docker exec ct-a ping -c1 -W2 ct-b >/dev/null 2>&1 || {
  echo "FAIL: A cannot even reach B — fixture changed. Re-run setup."
  exit 1
}
docker exec ct-a ping -c1 -W2 ct-c >/dev/null 2>&1 && {
  echo "FAIL: A can reach C already — the asymmetry is gone. Re-run setup."
  exit 1
}

echo "PASS: Both facts reproduced. Now map before fixing."
exit 0
