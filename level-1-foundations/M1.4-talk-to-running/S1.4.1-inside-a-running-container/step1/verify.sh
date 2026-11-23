#!/bin/bash
# step1/verify.sh — websrv is running.

set -e

STATE=$(docker inspect -f '{{.State.Running}}' websrv 2>/dev/null || true)
if [ "$STATE" != "true" ]; then
  echo "FAIL: 'websrv' is not running."
  echo "      Ask the instructor to re-run the scenario setup."
  exit 1
fi

echo "PASS: websrv is running. Now go inside it."
exit 0
