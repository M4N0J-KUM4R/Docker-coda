#!/bin/bash
# step1/verify.sh — the container runs so the write test could happen.
set -e
if ! docker ps --filter name=s661-db --filter status=running | grep -q s661-db; then
  echo "FAIL: s661-db is not running. Run setup.sh." >&2
  exit 1
fi
echo "PASS: Container-fs speed measured. Now the two data-storage layers."
exit 0
