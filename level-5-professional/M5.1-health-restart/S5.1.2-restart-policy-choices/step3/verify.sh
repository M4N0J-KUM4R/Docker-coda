#!/bin/bash
# step3/verify.sh — a successful job is not restarted.
set -e

if [ ! "$(docker inspect -f '{{.State.ExitCode}}' s512-job 2>/dev/null || true)" = "0" ]; then
  echo "FAIL: s512-job did not exit with code 0."
  echo "      Run: docker run --name s512-job --restart on-failure busybox:latest sh -c 'echo job done; exit 0'"
  exit 1
fi
rc=$(docker inspect -f '{{.RestartCount}}' s512-job)
if [ "$rc" != "0" ]; then
  echo "FAIL: s512-job was restarted $rc times, but a successful job must stay finished."
  exit 1
fi
echo "PASS: The job finished with code 0 and on-failure left it alone (0 restarts)."
exit 0
