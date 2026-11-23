#!/bin/bash
# step2/verify.sh — a fresh notes-app exists and its /data/notes.txt is gone.

set -e

STATE=$(docker inspect -f '{{.State.Running}}' notes-app 2>/dev/null || true)
if [ "$STATE" != "true" ]; then
  echo "FAIL: notes-app is not running."
  echo "      Run: docker run -dit --name notes-app alpine:3.19 sh"
  exit 1
fi

if docker exec notes-app test -f /data/notes.txt 2>/dev/null; then
  echo "FAIL: The old note still exists — the container was restarted, not replaced."
  echo "      Run: docker rm -f notes-app && docker run -dit --name notes-app alpine:3.19 sh"
  exit 1
fi

echo "PASS: New container, empty /data. The restart ate the data — reproduced."
exit 0
