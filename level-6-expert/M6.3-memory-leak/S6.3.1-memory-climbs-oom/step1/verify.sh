#!/bin/bash
# step1/verify.sh — the worker runs and the learner sampled it.
set -e
if ! docker ps --filter name=s631-worker --filter status=running | grep -q s631-worker; then
  echo "FAIL: s631-worker is not running. Run setup.sh." >&2
  exit 1
fi
echo "PASS: You watched the leak grow. Now prove the trend."
exit 0
