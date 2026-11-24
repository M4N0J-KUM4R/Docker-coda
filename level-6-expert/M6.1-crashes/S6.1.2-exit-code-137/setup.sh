#!/bin/bash
# setup.sh — S6.1.2 "Exit Code 137"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s612-victim >/dev/null 2>&1 || true
echo "Lab ready. No containers are running yet — you start the investigation."
exit 0
