#!/bin/bash
# step2/verify.sh — a uid-1001 write succeeded.

set -e

[ -f /tmp/s422-share/app.txt ] || {
  echo "FAIL: /tmp/s422-share/app.txt missing."
  echo "      Run: docker run --rm -v /tmp/s422-share:/work --user 1001 alpine:3.19 sh -c 'echo from-container > /work/app.txt'"
  exit 1
}

echo "PASS: Matching uids, pain gone. Now escape 2 for when you cannot match."
exit 0
