#!/bin/bash
# step2/verify.sh — verify all containers are gone.

set -e

# Check that NO containers exist (running OR stopped)
CONTAINER_COUNT=$(docker ps -aq | wc -l)
if [ "$CONTAINER_COUNT" -ne 0 ]; then
  echo "FAIL: There are still $CONTAINER_COUNT container(s) on the machine."
  echo "      Run: docker rm -f \$(docker ps -aq)"
  echo "      (Or stop them first with docker stop \$(docker ps -q), then docker rm \$(docker ps -aq))"
  exit 1
fi

echo "PASS: All containers removed. The machine is container-free."
exit 0
