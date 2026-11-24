#!/bin/bash
# step2/verify.sh — userapp runs as non-root.

set -e

UID_=$(docker inspect userapp --format '{{.Config.User}}' 2>/dev/null || true)
if [ -z "$UID_" ] || [ "$UID_" = "0" ] || [ "$UID_" = "root" ]; then
  echo "FAIL: userapp is not configured to run as a non-root user."
  echo "      The Dockerfile needs: USER 1000"
  exit 1
fi

S=$(docker inspect -f '{{.State.Running}}' userapp 2>/dev/null || true)
[ "$S" = "true" ] || { echo "FAIL: userapp is not running." >&2; exit 1; }

TOP=$(docker top userapp 2>/dev/null || true)
if echo "$TOP" | awk 'NR>1 {print $1}' | grep -qx root; then
  echo "FAIL: The process still runs as root."
  exit 1
fi

echo "PASS: The process runs as uid 1000. Least privilege, one line."
exit 0
