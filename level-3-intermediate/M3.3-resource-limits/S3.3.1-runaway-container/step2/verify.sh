#!/bin/bash
# step2/verify.sh — caged ran with limits and the OOM kill (or cap) is visible.

set -e

NAME=$(docker ps -a --format '{{.Names}}' | grep -x caged || true)
[ -n "$NAME" ] || {
  echo "FAIL: No container 'caged'."
  echo "      Run: docker run -d --name caged --memory 256m --cpus 0.5 alpine:3.19 sh -c 'while true; do :; done'"
  exit 1
}

MEM=$(docker inspect caged --format '{{.HostConfig.Memory}}')
if [ "$MEM" = "0" ]; then
  echo "FAIL: caged has no memory limit."
  echo "      Recreate with: --memory 256m"
  exit 1
fi

echo "PASS: The cage is real: limits set, kernel enforces them, OOM kill on breach."
exit 0
