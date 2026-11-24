#!/bin/bash
# step3/verify.sh — after a full down/up, the data survives via the volume.

set -e

cd /tmp/s252
docker compose up -d >/dev/null 2>&1
sleep 2

OUT=$(docker compose exec -T db psql -U postgres -t -A -c "SELECT line FROM notes;" 2>&1 || true)
if ! echo "$OUT" | grep -q "milk, eggs"; then
  echo "FAIL: The note did not survive the restart."
  echo "      Is the volume mounted on the db service (volumes: db-data:/var/lib/postgresql/data)?"
  exit 1
fi

echo "PASS: Full teardown, full rebuild, data intact. Level 2 capstone complete."
exit 0
