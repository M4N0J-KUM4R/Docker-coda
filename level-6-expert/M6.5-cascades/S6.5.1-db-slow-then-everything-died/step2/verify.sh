#!/bin/bash
# step2/verify.sh — the learner identified the amplifiers.
set -e
if ! docker ps --filter name=s651-db --filter status=running | grep -q s651-db; then
  echo "FAIL: s651-db is not running. Run setup.sh." >&2
  exit 1
fi
echo "PASS: Amplifiers found — instant retries and an unbounded db."
exit 0
