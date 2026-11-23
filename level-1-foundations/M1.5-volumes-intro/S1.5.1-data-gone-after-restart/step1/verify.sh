#!/bin/bash
# step1/verify.sh — notes-app is running and its note file exists inside.

set -e

OUT=$(docker exec notes-app cat /data/notes.txt 2>/dev/null || true)
if [ "$OUT" != "milk, eggs" ]; then
  echo "FAIL: The note is not saved in the container."
  echo "      Run: docker exec notes-app sh -c 'echo \"milk, eggs\" > /data/notes.txt'"
  exit 1
fi

echo "PASS: The note is saved — inside the container. For now."
exit 0
