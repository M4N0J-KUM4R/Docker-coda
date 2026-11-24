#!/bin/bash
# step4/verify.sh — lab cleaned.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^tenant-' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: Lab tenants still present. Clean: docker rm -f tenant-api tenant-web tenant-leak"
  exit 1
fi

echo "PASS: Incident arc complete — find, read, contain, cure, prevent."
exit 0
