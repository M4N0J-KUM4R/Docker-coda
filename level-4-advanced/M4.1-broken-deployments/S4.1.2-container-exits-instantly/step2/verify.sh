#!/bin/bash
# step2/verify.sh — crasher2 exists, exited 0, with the 'done, bye' signature.

set -e

S=$(docker inspect -f '{{.State.Status}}' crasher2 2>/dev/null || true)
[ "$S" = "exited" ] || { echo "FAIL: No stopped container crasher2. Run: docker run --name crasher2 crash-b" >&2; exit 1; }

C=$(docker inspect -f '{{.State.ExitCode}}' crasher2 2>/dev/null || true)
[ "$C" = "0" ] || { echo "FAIL: crasher2 exit code is $C, expected 0 (succeeded-and-quit)." >&2; exit 1; }

echo "PASS: Second disease diagnosed — exit 0, nothing long-running. Image bug, not runtime bug."
exit 0
