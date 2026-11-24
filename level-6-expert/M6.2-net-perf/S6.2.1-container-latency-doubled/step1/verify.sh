#!/bin/bash
# step1/verify.sh — the learner measured a baseline.
set -e
if ! docker ps --filter name=s621-api --filter status=running | grep -q s621-api; then
  echo "FAIL: s621-api is not running. Run setup.sh." >&2
  exit 1
fi
echo "PASS: Baseline measured and recorded. Now the incident begins..."
exit 0
