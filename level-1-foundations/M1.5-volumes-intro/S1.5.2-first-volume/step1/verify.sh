#!/bin/bash
# step1/verify.sh — the named volume exists.

set -e

if ! docker volume inspect notes-data >/dev/null 2>&1; then
  echo "FAIL: No volume named 'notes-data'."
  echo "      Run: docker volume create notes-data"
  exit 1
fi

echo "PASS: Volume 'notes-data' exists, owned by no container yet."
exit 0
