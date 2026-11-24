#!/bin/bash
# step2/verify.sh — the new counter shows up on the metrics page.
set -e
if ! docker exec s522-app wget -qO- http://localhost:8080/metrics 2>/dev/null | grep -q "^payments_total"; then
  echo "FAIL: The payments_total counter is not on the /metrics page."
  echo "      Add the line 'payments_total 4' to /tmp/s522-site/metrics."
  exit 1
fi
echo "PASS: The metrics page now reports payments too."
exit 0
