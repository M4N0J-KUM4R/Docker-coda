#!/bin/bash
# step2/verify.sh — we can't see the learner's terminal history, so verify they
# *could* exec: the container is running and has a shell to exec into.

set -e

STATE=$(docker inspect -f '{{.State.Running}}' websrv 2>/dev/null || true)
if [ "$STATE" != "true" ]; then
  echo "FAIL: 'websrv' stopped. Did you exit and stop it?"
  echo "      exec must leave the container running. Restart the scenario setup."
  exit 1
fi

# Prove exec works right now
if ! docker exec websrv true 2>/dev/null; then
  echo "FAIL: Could not exec into 'websrv'."
  echo "      Run: docker exec -it websrv sh"
  exit 1
fi

echo "PASS: exec works into the still-running container. exec never stops the container."
exit 0
