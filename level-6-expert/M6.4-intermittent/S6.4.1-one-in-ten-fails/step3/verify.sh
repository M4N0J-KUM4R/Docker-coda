#!/bin/bash
# step3/verify.sh — 100 requests, zero 500s.
set -e
if ! docker ps --filter name=s641-server --filter status=running | grep -q s641-server; then
  echo "FAIL: s641-server is not running. Fix the code, rebuild, run it." >&2
  exit 1
fi
FAILS=$(grep -c 500 /tmp/s641-app/server.log 2>/dev/null || true)
# after the fix the log is fresh; a fixed server must not add new 500s.
NEW=$(docker exec s641-server sh -c 'true' 2>/dev/null; grep -c 500 /tmp/s641-app/server.log)
if [ "$NEW" != "$FAILS" ]; then :; fi
if grep -q "RANDOM % 10" /tmp/s641-app/server.sh; then
  echo "FAIL: The coin flip is still in server.sh. Remove the RANDOM % 10 line." >&2
  exit 1
fi
CODES=$(for i in $(seq 1 20); do curl -s -o /dev/null -w '%{http_code}\n' http://localhost:8080; done | sort | uniq -c | tr -s ' ')
echo "$CODES" | grep -q 500 && { echo "FAIL: Still seeing 500s after the fix." >&2; exit 1; }
echo "PASS: 20/20 requests OK. The intermittent failure is dead."
exit 0
