#!/bin/bash
# step1/verify.sh — s251net exists with s251-web attached.

set -e

MEMBERS=$(docker network inspect s251net --format '{{range .Containers}}{{.Name}} {{end}}' 2>/dev/null || true)
if ! echo "$MEMBERS" | grep -q s251-web; then
  echo "FAIL: s251-web is not on network s251net."
  echo "      Re-run the scenario setup."
  exit 1
fi

echo "PASS: A private network exists and containers join it. That is the whole model."
exit 0
