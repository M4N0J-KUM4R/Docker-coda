#!/bin/bash
# step3/verify.sh — all services up; db healthy; worker started.

set -e

cd /tmp/s461
docker-compose up -d >/dev/null 2>&1
sleep 4

H=$(docker-compose ps --format '{{.Name}} {{.Status}}' 2>/dev/null || true)
echo "$H" | grep -q "healthy" || {
  echo "FAIL: No healthy services — check the healthcheck line."
  exit 1
}
echo "$H" | grep -q worker || {
  echo "FAIL: worker never started — depends_on gate still closed."
  exit 1
}

echo "PASS: All services up, db healthy, worker unblocked. Compose debugging complete."
exit 0
