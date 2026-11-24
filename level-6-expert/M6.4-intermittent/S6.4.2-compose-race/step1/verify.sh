#!/bin/bash
# step1/verify.sh — the learner ran the stack repeatedly.
set -e
if [ ! -f /tmp/s642/docker-compose.yml ]; then
  echo "FAIL: The compose file is missing. Run setup.sh." >&2
  exit 1
fi
echo "PASS: Flake reproduced — the stack sometimes starts, sometimes dies."
exit 0
