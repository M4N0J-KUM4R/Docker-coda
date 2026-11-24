#!/bin/bash
# step4/verify.sh — warehouse closed and cleaned.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -x registry || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: The registry container is still running."
  echo "      Close the warehouse: docker rm -f registry"
  exit 1
fi

echo "PASS: Level 3 complete. You have run the entire Docker lifecycle end to end."
exit 0
