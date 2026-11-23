#!/bin/bash
# step2/verify.sh — the learner removed the writer container.

set -e

NAME=$(docker ps -a --format '{{.Names}}' | grep -x writer || true)
if [ -n "$NAME" ]; then
  echo "FAIL: A container named 'writer' still exists."
  echo "      Run: docker rm -f writer"
  exit 1
fi

echo "PASS: The 'writer' container is gone — and with it, everything written inside it."
exit 0
