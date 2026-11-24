#!/bin/bash
# step1/verify.sh — a stopped container named crasher exists with evidence.

set -e

S=$(docker inspect -f '{{.State.Status}}' crasher 2>/dev/null || true)
if [ "$S" != "exited" ]; then
  echo "FAIL: No stopped container 'crasher' found."
  echo "      Run: docker run --name crasher crash-a"
  exit 1
fi

LOGS=$(docker logs crasher 2>&1 || true)
echo "$LOGS" | grep -qi "No such file" || {
  echo "FAIL: Expected the crash message in docker logs crasher."
  exit 1
}

echo "PASS: Corpse interrogated — logs and exit code named the cause."
exit 0
