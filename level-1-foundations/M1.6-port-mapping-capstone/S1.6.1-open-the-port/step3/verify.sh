#!/bin/bash
# step3/verify.sh — capstone: custom page served through the published port.

set -e

BODY=$(curl -s --max-time 5 http://localhost:8080/ || true)
if ! echo "$BODY" | grep -qi "Level 1 complete"; then
  echo "FAIL: The custom page is not showing on http://localhost:8080."
  echo "      Run: docker run -d --name site -p 8080:80 -v /tmp/s161-html:/usr/share/nginx/html:ro nginx:alpine"
  exit 1
fi

echo "PASS: Custom page, named container, published port. Level 1 complete — you ran a real deployment."
exit 0
