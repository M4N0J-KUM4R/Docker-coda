#!/bin/bash
# step3/verify.sh — cleanup done; the bites were experienced.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -x userapp || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: userapp still around. Clean up: docker rm -f userapp"
  exit 1
fi

echo "PASS: You felt where non-root bites — installs and mount permissions — and know the adduser+chown+USER pattern."
exit 0
