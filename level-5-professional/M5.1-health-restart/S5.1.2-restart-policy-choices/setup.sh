#!/bin/bash
# setup.sh — S5.1.2 "Pick the Right Restart Policy"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

for c in s512-web s512-worker s512-job; do
  docker rm -f "$c" >/dev/null 2>&1 || true
done

echo "Lab ready. Nothing is running yet — step 1 starts the web server."
exit 0
