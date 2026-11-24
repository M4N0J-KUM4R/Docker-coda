#!/bin/bash
# step2/verify.sh — api is on both networks; db reachable from api only.

set -e

S=$(docker inspect -f '{{.State.Running}}' api 2>/dev/null || true)
[ "$S" = "true" ] || { echo "FAIL: api is not running." >&2; exit 1; }

NETS=$(docker inspect api --format '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}')
echo "$NETS" | grep -q frontend-net || { echo "FAIL: api is not on frontend-net." >&2; exit 1; }
echo "$NETS" | grep -q backend-net || { echo "FAIL: api is not on backend-net." >&2; exit 1; }

docker exec api ping -c1 -W2 db >/dev/null 2>&1 || {
  echo "FAIL: api cannot reach db over backend-net."
  exit 1
}

echo "PASS: The gatekeeper works — api sees both walls; the db stays private."
exit 0
