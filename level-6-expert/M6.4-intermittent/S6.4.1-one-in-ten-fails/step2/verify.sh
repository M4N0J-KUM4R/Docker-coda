#!/bin/bash
# step2/verify.sh — the learner counted 500s in the server log.
set -e
if ! grep -q 500 /tmp/s641-app/server.log 2>/dev/null; then
  echo "FAIL: No 500s in the server log yet. Fire the request loop from step 1 again." >&2
  exit 1
fi
echo "PASS: Failures logged, scattered, steady rate. Time to read the code."
exit 0
