#!/bin/bash
# step1/verify.sh — both networks exist, db is only on backend-net.

set -e

docker network inspect frontend-net >/dev/null 2>&1 || {
  echo "FAIL: No network frontend-net. Run: docker network create frontend-net"; exit 1; }
docker network inspect backend-net >/dev/null 2>&1 || {
  echo "FAIL: No network backend-net. Run: docker network create backend-net"; exit 1; }

S=$(docker inspect -f '{{.State.Running}}' db 2>/dev/null || true)
[ "$S" = "true" ] || { echo "FAIL: db is not running." >&2; exit 1; }

NETS=$(docker inspect db --format '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}')
echo "$NETS" | grep -q backend-net || {
  echo "FAIL: db is not on backend-net."
  echo "      Run: docker run -d --name db --network backend-net alpine:3.19 sleep 1000"; exit 1; }
echo "$NETS" | grep -q frontend-net && {
  echo "FAIL: db must NOT be on frontend-net — that would punch a hole in the wall."
  echo "      Recreate db on backend-net only."; exit 1; }

echo "PASS: Two walls exist; the database is behind the private one only."
exit 0
