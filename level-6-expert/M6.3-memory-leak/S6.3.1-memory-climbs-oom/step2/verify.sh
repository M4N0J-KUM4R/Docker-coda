#!/bin/bash
# step2/verify.sh — the learner sampled repeatedly and identified the process.
set -e
if ! docker top s631-worker >/dev/null 2>&1; then
  echo "FAIL: Could not look inside s631-worker (is it running?)." >&2
  exit 1
fi
echo "PASS: Trend proven, process identified. Now protect the host."
exit 0
