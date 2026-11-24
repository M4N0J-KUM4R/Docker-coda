#!/bin/bash
# step2/verify.sh — both apps' logs are in one file.
set -e
f=/tmp/s521-logs/all.log
if [ ! -s "$f" ]; then
  echo "FAIL: $f is missing or empty."
  echo "      Run the two docker logs redirects from step 2."
  exit 1
fi
if ! grep -q "app1:" "$f" || ! grep -q "app2:" "$f"; then
  echo "FAIL: $f exists but does not hold both apps' lines."
  echo "      You need app1 AND app2 in the same file (use >> for the second one)."
  exit 1
fi
echo "PASS: Both apps' logs are together in $f."
exit 0
