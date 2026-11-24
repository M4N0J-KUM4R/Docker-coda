#!/bin/bash
# step3/verify.sh — lab cleaned; log rotation understood.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^(logs-good|logs-bad|logs-capped)$' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: Lab containers still running."
  echo "      Clean up: docker rm -f logs-good logs-bad logs-capped"
  exit 1
fi

echo "PASS: stdout habit + rotation caps. Logs that outlive containers, disks that never fill."
exit 0
