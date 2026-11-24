#!/bin/bash
# step3/verify.sh — the container survives with a sane memory limit.
set -e
if ! docker ps --filter name=s612-victim --filter status=running | grep -q s612-victim; then
  echo "FAIL: s612-victim is not running." >&2
  echo "      Run the step 3 docker run command and wait a few seconds." >&2
  exit 1
fi
MEM=$(docker inspect -f '{{.HostConfig.Memory}}' s612-victim)
OOM=$(docker inspect -f '{{.State.OOMKilled}}' s612-victim)
if [ "$MEM" = "0" ] || [ "$OOM" = "true" ]; then
  echo "FAIL: The container needs a real --memory limit it can live inside." >&2
  exit 1
fi
echo "PASS: Honest memory limit, container alive, host protected."
exit 0
