#!/bin/bash
# step4/verify.sh — incident closed: container removed.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -x shop-api || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: The shop-api container is still around."
  echo "      Close the incident: docker rm -f shop-api"
  exit 1
fi

echo "PASS: Triage complete — logs, processes, port probe, restart attempt, clean shutdown."
exit 0
