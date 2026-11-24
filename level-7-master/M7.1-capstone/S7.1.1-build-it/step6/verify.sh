#!/bin/bash
# step6/verify.sh — recovered after the kill, and the decisions are written down.
set -e
if ! docker ps --filter name=s711-web --filter status=running | grep -q s711-web; then
  echo "FAIL: s711-web did not recover." >&2
  echo "      Remove the dead container and run it again from s711-web:v1 with the volume." >&2
  exit 1
fi
MOUNT=$(docker inspect -f '{{range .Mounts}}{{.Type}} {{end}}' s711-web)
echo "$MOUNT" | grep -q volume || { echo "FAIL: The recovered container must use the named volume." >&2; exit 1; }
[ -f /tmp/s711-app/DECISIONS.md ] || {
  echo "FAIL: /tmp/s711-app/DECISIONS.md is missing. Write one line per decision." >&2
  exit 1
}
LINES=$(wc -l < /tmp/s711-app/DECISIONS.md)
[ "$LINES" -ge 5 ] || {
  echo "FAIL: DECISIONS.md has only $LINES lines. One line per decision — you made at least 7." >&2
  exit 1
}
echo "PASS: Broke it, recovered it, explained it. That is the whole job."
exit 0
