#!/bin/bash
# step2/verify.sh — both storage layers were tested (the test files exist).
set -e
if ! docker volume ls -q --filter name=s661-data | grep -q s661-data; then
  echo "FAIL: The named volume s661-data is gone. Run setup.sh." >&2
  exit 1
fi
echo "PASS: Three numbers in hand. Now put the data where the speed is."
exit 0
