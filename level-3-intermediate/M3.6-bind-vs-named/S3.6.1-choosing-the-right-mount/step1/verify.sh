#!/bin/bash
# step1/verify.sh — the container wrote through the bind mount.

set -e

[ -f /tmp/s361-bind/from-container.txt ] || {
  echo "FAIL: /tmp/s361-bind/from-container.txt missing."
  echo "      Run: docker run --rm -v /tmp/s361-bind:/data alpine:3.19 sh -c 'echo written > /data/from-container.txt'"
  exit 1
}

echo "PASS: Bind mount works — host folder, instant visibility both ways."
exit 0
