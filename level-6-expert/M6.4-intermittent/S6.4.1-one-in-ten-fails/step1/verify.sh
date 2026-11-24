#!/bin/bash
# step1/verify.sh — the learner saw and counted the failures.
set -e
# The count check is done in step 3; here we require the loop was run at all
# (the server log records every served request).
N=$(wc -l < /tmp/s641-app/server.log 2>/dev/null || echo 0)
if [ "$N" -lt 50 ]; then
  echo "FAIL: The server has seen fewer than 50 requests. Run the step 1 loop of 100 requests." >&2
  exit 1
fi
echo "PASS: Reproduced — roughly one in ten returns 500. Now catch it in the logs."
exit 0
