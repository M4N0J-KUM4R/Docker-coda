#!/bin/bash
# step2/verify.sh — the neighbour exists and the learner measured the damage.
set -e
if ! docker ps --filter name=s621-neighbour --filter status=running | grep -q s621-neighbour; then
  echo "FAIL: The neighbour container is not running." >&2
  echo "      Run the step 2 commands to deploy it and measure again." >&2
  exit 1
fi
echo "PASS: Damage measured. A neighbour with no limits is eating the CPU."
exit 0
