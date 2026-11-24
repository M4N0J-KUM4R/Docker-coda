#!/bin/bash
# setup.sh — S5.3.2 "Lock the File System"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s532-rw s532-ro >/dev/null 2>&1 || true
echo "Lab ready. Step 1 runs a normal writable container."
exit 0
