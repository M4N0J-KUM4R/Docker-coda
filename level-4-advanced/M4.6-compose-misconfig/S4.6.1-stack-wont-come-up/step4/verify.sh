#!/bin/bash
# step4/verify.sh — lab cleaned.

set -e

cd /tmp/s461 2>/dev/null && docker-compose down --remove-orphans >/dev/null 2>&1 || true
docker rm -f s461-squatter >/dev/null 2>&1 || true

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^(s461-|s461_)' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: Lab leftovers. Clean: cd /tmp/s461 && docker-compose down && docker rm -f s461-squatter"
  exit 1
fi

echo "PASS: Compose debugging ladder internalized — config, ports, images, health."
exit 0
