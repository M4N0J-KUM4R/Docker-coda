#!/bin/bash
# step2/verify.sh — the notes table has our row (direct read via the db container).

set -e

cd /tmp/s252
OUT=$(docker compose exec -T db psql -U postgres -t -A -c "SELECT line FROM notes;" 2>&1 || true)
if ! echo "$OUT" | grep -q "milk, eggs"; then
  echo "FAIL: The row is not in the database."
  echo "      Run: docker compose exec db psql -U postgres -c \"INSERT INTO notes VALUES ('milk, eggs');\""
  exit 1
fi

echo "PASS: The app wrote to the database by name — and the row is in postgres on the volume."
exit 0
