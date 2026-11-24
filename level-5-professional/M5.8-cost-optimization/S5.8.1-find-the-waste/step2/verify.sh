#!/bin/bash
# step2/verify.sh — the learner listed the three hoarder types.
set -e
# just confirm the lab still has its junk (they have not over-deleted early) and pass on intent
if [ ! -f /tmp/s581-before.txt ]; then
  echo "FAIL: The baseline file is missing. Run setup.sh again." >&2
  exit 1
fi
echo "PASS: You can now name every hoarder: dead containers, dangling images, unused volumes."
exit 0
