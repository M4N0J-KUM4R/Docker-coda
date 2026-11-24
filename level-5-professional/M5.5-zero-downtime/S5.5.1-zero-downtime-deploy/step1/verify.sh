#!/bin/bash
# step1/verify.sh — the learner saw requests fail during a restart.
set -e
if ! docker logs s551-loop 2>/dev/null | grep -qv '^200$'; then
  echo "FAIL: The loop log shows no failures." >&2
  echo "      Run the loop from step 1, restart s551-v1 while it runs, then check docker logs s551-loop." >&2
  exit 1
fi
echo "PASS: You saw it — restarting the container drops real requests."
exit 0
