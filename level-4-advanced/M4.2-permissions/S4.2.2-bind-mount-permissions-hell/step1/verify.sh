#!/bin/bash
# step1/verify.sh — the root-written file exists on the host (evidence of the pain).

set -e

[ -f /tmp/s422-share/rootfile.txt ] || {
  echo "FAIL: /tmp/s422-share/rootfile.txt missing."
  echo "      Run the root-writer command from step 1."
  exit 1
}

OWN=$(stat -c '%u' /tmp/s422-share/rootfile.txt 2>/dev/null || true)
if [ "$OWN" != "0" ]; then
  echo "FAIL: rootfile.txt is owned by uid $OWN, not 0 — fixture changed."
  exit 1
fi

echo "PASS: Felt both directions: denied as 1000, root-owned files as 0. Now the escapes."
exit 0
