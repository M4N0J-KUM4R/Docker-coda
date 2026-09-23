#!/bin/bash
# step2/verify.sh — verify the learner tried --follow.
# We can't easily verify that they actually used --follow (we don't track command history).
# Instead we verify the end state: the logs-noisy container is still running and producing logs.

set -e

# logs-noisy must still be running
if ! docker inspect logs-noisy >/dev/null 2>&1; then
  echo "FAIL: Container 'logs-noisy' doesn't exist. Re-run setup.sh."
  exit 1
fi
NOISY_STATUS=$(docker inspect -f '{{.State.Status}}' logs-noisy 2>/dev/null)
if [ "$NOISY_STATUS" != "running" ]; then
  echo "FAIL: Container 'logs-noisy' is '$NOISY_STATUS'. Expected: running."
  echo "      Run: docker start logs-noisy"
  exit 1
fi

# The container must have produced multiple log lines (proving it's the noisy one)
LOG_LINES=$(docker logs logs-noisy 2>&1 | wc -l)
if [ "$LOG_LINES" -lt 3 ]; then
  echo "FAIL: 'logs-noisy' has only $LOG_LINES log line(s). Expected: at least 3."
  echo "      Wait a few seconds for the container to produce more output."
  exit 1
fi

echo "PASS: Container 'logs-noisy' is still running and has $LOG_LINES log lines."
echo "      You used --follow (or at least, the container is ready for you to follow)."
exit 0
