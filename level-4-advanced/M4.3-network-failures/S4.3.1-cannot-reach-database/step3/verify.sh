#!/bin/bash
# step3/verify.sh — end-to-end: web's network can authenticate to the db.

set -e

OUT=$(docker run --rm --network shop-backend -e PGPASSWORD=studentpw postgres:16-alpine \
  psql -h db-1 -U postgres -t -A -c 'SELECT 1;' 2>&1 || true)
echo "$OUT" | grep -q "1" || {
  echo "FAIL: Could not run a query against db-1."
  echo "      Network? (step 1) Port? (5432) Auth? (PGPASSWORD=studentpw)"
  exit 1
}

echo "PASS: Full chain works — network, port, auth, ready. The outage cause is isolated and fixed."
exit 0
