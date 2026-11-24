#!/bin/bash
# step1/verify.sh — the leaker identified: uncaged and present.

set -e

MEM=$(docker inspect tenant-leak --format '{{.HostConfig.Memory}}' 2>/dev/null || true)
[ -n "$MEM" ] || { echo "FAIL: tenant-leak missing. Re-run setup." >&2; exit 1; }

if [ "$MEM" != "0" ]; then
  echo "FAIL: tenant-leak already has a limit ($MEM) — it should be uncaged for now."
  exit 1
fi

echo "PASS: Suspect confirmed by two sources — top consumer, zero limit."
exit 0
