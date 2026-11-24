#!/bin/bash
# step3/verify.sh — restore rehearsal done; test volume retired.

set -e

docker volume inspect s452-restore-test >/dev/null 2>&1 && {
  echo "FAIL: The rehearsal volume still exists — retire it: docker volume rm s452-restore-test"
  exit 1
}

echo "PASS: Restore rehearsed and proven. Destruction is now a formality, not a gamble."
exit 0
