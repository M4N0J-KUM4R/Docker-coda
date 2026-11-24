#!/bin/bash
# step3/verify.sh — the deploy script exists and pushed a new tag.
set -e
if [ ! -x /tmp/s571-app/deploy.sh ]; then
  echo "FAIL: /tmp/s571-app/deploy.sh does not exist or is not executable." >&2
  echo "      Write the deploy.sh from step 3 and run it." >&2
  exit 1
fi
TAGS=$(curl -s localhost:5000/v2/s571-app/tags/list 2>/dev/null || true)
echo "$TAGS" | grep -q '"' || { echo "FAIL: Could not reach the registry tags list." >&2; exit 1; }
COUNT=$(echo "$TAGS" | grep -o '"' | wc -l)
if [ "$COUNT" -lt 4 ]; then
  echo "FAIL: Only one tag in the registry ($TAGS). Run deploy.sh a second time." >&2
  exit 1
fi
echo "PASS: The script pushed more than one release tag. That is a pipeline."
exit 0
