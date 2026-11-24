#!/bin/bash
# step2/verify.sh — the learner read the crash message.
set -e
if [ -z "$(docker logs s611-payments 2>/dev/null)" ]; then
  echo "FAIL: The logs are empty — did you run setup.sh again and empty them?" >&2
  exit 1
fi
echo "PASS: The container confessed: a config check failed. Now find the cause."
exit 0
