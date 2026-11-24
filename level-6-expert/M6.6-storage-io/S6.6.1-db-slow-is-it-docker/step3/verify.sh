#!/bin/bash
# step3/verify.sh — the db container uses the named volume for its data.
set -e
if ! docker ps --filter name=s661-db --filter status=running | grep -q s661-db; then
  echo "FAIL: s661-db is not running." >&2
  exit 1
fi
MOUNTS=$(docker inspect -f '{{range .Mounts}}{{.Type}} {{.Destination}} {{end}}' s661-db)
echo "$MOUNTS" | grep -q "volume /var/lib/db" || {
  echo "FAIL: The db does not use the named volume at /var/lib/db (mounts: $MOUNTS)." >&2
  echo "      Recreate it with -v s661-data:/var/lib/db" >&2
  exit 1
}
echo "PASS: Data on the fastest layer, surviving restarts. Docker is innocent."
exit 0
