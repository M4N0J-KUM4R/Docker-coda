#!/bin/bash
# step2/verify.sh — the learner found OOMKilled=true.
set -e
OOM=$(docker inspect -f '{{.State.OOMKilled}}' s612-victim 2>/dev/null || echo missing)
if [ "$OOM" != "true" ]; then
  echo "FAIL: OOMKilled is not true on s612-victim ($OOM)." >&2
  echo "      Read the state with the docker inspect command from step 2." >&2
  exit 1
fi
echo "PASS: Proof in hand — the kernel killed it for memory. Not a colleague."
exit 0
