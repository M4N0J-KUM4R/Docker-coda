#!/bin/bash
# step2/verify.sh — notes-app runs with the volume mounted and the note is in the volume.

set -e

OUT=$(docker exec notes-app cat /data/notes.txt 2>/dev/null || true)
if [ "$OUT" != "milk, eggs" ]; then
  echo "FAIL: The note is not readable inside the container."
  echo "      Run: docker exec notes-app sh -c 'echo \"milk, eggs\" > /data/notes.txt'"
  exit 1
fi

MNT=$(docker inspect -f '{{range .Mounts}}{{.Name}} {{end}}' notes-app 2>/dev/null || true)
if ! echo "$MNT" | grep -q notes-data; then
  echo "FAIL: notes-app is not using the volume. It must be started with:"
  echo "      docker run -dit --name notes-app -v notes-data:/data alpine:3.19 sh"
  exit 1
fi

echo "PASS: The note lives in the volume now — outside the container."
exit 0
