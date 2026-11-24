#!/bin/bash
# step4/verify.sh — lab cleaned.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^(web-1|db-1|probe)$' || true)
NETS=$(docker network ls --format '{{.Name}}' | grep -E 'shop-(front|back)end' || true)
if [ -n "$LEFT" ] || [ -n "$NETS" ]; then
  echo "FAIL: Lab leftovers."
  echo "      Clean: docker rm -f web-1 db-1 && docker network rm shop-frontend shop-backend"
  exit 1
fi

echo "PASS: Incident closed. Five-check runbook internalized."
exit 0
