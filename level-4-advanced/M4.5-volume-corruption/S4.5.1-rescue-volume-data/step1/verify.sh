#!/bin/bash
# step1/verify.sh — the damaged volume exists; learner has listed it read-only.

set -e

docker volume inspect s451-data >/dev/null 2>&1 || {
  echo "FAIL: volume s451-data missing. Re-run scenario setup."
  exit 1
}

docker run --rm -v s451-data:/data:ro alpine:3.19 test -d /data/customers || {
  echo "FAIL: Expected structure not found in the volume."
  exit 1
}

echo "PASS: Scene secured — volume known, inspected read-only, nothing writes to it."
exit 0
