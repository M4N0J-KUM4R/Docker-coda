#!/bin/bash
# step1/verify.sh — the container died with 137.
set -e
CODE=$(docker inspect -f '{{.State.ExitCode}}' s612-victim 2>/dev/null || echo missing)
if [ "$CODE" != "137" ]; then
  echo "FAIL: s612-victim did not die with exit code 137 (got: $CODE)." >&2
  echo "      Run the step 1 command and wait ~5 seconds." >&2
  exit 1
fi
echo "PASS: Reproduced — Exited (137). Now find the killer's receipt."
exit 0
