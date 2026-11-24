#!/bin/bash
# step3/verify.sh — a live stream file holds lines from both apps.
set -e
f=/tmp/s521-logs/live.log
if [ ! -s "$f" ]; then
  echo "FAIL: $f is missing or empty."
  echo "      Start the two docker logs -f followers from step 3 and wait 5 seconds."
  exit 1
fi
if ! grep -q "app1:" "$f" || ! grep -q "app2:" "$f"; then
  echo "FAIL: $f does not hold both apps yet."
  echo "      Wait 5 more seconds — the apps print a line every 2 seconds."
  exit 1
fi
pkill -f "docker logs -f" >/dev/null 2>&1 || true
echo "PASS: Live logs from both apps flow into one file."
exit 0
