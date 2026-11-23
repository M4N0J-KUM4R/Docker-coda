#!/bin/bash
# step3/verify.sh — the clue is still in the container; the learner has seen it.
# We verify the container still holds the evidence (state check, not history).

set -e

OUT=$(docker exec websrv cat /etc/app-config.txt 2>/dev/null || true)
if [ "$OUT" != "APP_ENV=staging" ]; then
  echo "FAIL: Could not read /etc/app-config.txt inside websrv."
  echo "      Run: docker exec websrv sh -c 'cat /etc/app-config.txt'"
  exit 1
fi

# tidy up the scenario container
docker rm -f websrv >/dev/null 2>&1 || true

echo "PASS: You entered a running container, read its real files, and found the answer. Websrv cleaned up."
exit 0
