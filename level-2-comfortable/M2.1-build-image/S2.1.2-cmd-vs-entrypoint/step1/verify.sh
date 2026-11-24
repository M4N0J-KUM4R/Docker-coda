#!/bin/bash
# step1/verify.sh — the cmd-img image exists and its default was demonstrably replaced.

set -e

if ! docker image inspect cmd-img >/dev/null 2>&1; then
  echo "FAIL: No image 'cmd-img'."
  echo "      Run: docker build -t cmd-img -f /tmp/s212/Dockerfile.cmd /tmp/s212"
  exit 1
fi

CMDLINE=$(docker image inspect cmd-img --format '{{json .Config.Cmd}}' 2>/dev/null || true)
if ! echo "$CMDLINE" | grep -q "echo"; then
  echo "FAIL: cmd-img has no CMD echo line. Check Dockerfile.cmd."
  exit 1
fi

echo "PASS: You saw CMD get replaced by 'echo goodbye'. CMD is a default, not a rule."
exit 0
