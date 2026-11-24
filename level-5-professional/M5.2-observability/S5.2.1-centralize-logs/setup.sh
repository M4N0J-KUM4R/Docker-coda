#!/bin/bash
# setup.sh — S5.2.1 "One Place for All the Logs"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s521-app1 s521-app2 >/dev/null 2>&1 || true
rm -rf /tmp/s521-logs
mkdir -p /tmp/s521-logs

echo "Lab ready. Step 1 starts the two app containers."
exit 0
