#!/bin/bash
# step4/verify.sh — a third viewer service is up and can reach web by name.
set -e
cd /tmp/s241 || { echo "FAIL: /tmp/s241 is missing. Run setup.sh." >&2; exit 1; }
if ! docker compose -p s241 ps --status running 2>/dev/null | grep -q viewer; then
  echo "FAIL: The viewer service is not running." >&2
  echo "      Add the viewer service to compose.yaml and run docker compose -p s241 up -d." >&2
  exit 1
fi
if ! docker compose -p s241 exec -T viewer ping -c1 web >/dev/null 2>&1; then
  echo "FAIL: viewer cannot reach web by name." >&2
  echo "      Run: docker compose -p s241 exec viewer ping -c1 web" >&2
  exit 1
fi
echo "PASS: Three services, one file, one network. That is compose."
exit 0
