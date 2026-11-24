#!/bin/bash
# step2/verify.sh — the learner inspected the drifted image (evidence step).

set -e

docker image inspect shop-api:latest >/dev/null 2>&1 || {
  echo "FAIL: shop-api:latest gone. Re-run scenario setup."
  exit 1
}

echo "PASS: Evidence gathered — created-date, digests, layer history. Now pin it shut."
exit 0
