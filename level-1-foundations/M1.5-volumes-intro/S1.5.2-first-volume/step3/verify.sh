#!/bin/bash
# step3/verify.sh — after the container replacement, the volume still has the note.

set -e

STATE=$(docker inspect -f '{{.State.Running}}' notes-app 2>/dev/null || true)
if [ "$STATE" != "true" ]; then
  echo "FAIL: notes-app is not running."
  echo "      Run: docker run -dit --name notes-app -v notes-data:/data alpine:3.19 sh"
  exit 1
fi

OUT=$(docker exec notes-app cat /data/notes.txt 2>/dev/null || true)
if [ "$OUT" != "milk, eggs" ]; then
  echo "FAIL: The note did not survive. Was the volume mounted (-v notes-data:/data)?"
  exit 1
fi

echo "PASS: Container replaced, data survived. That is what volumes are for."
exit 0
