#!/bin/bash
# step2/verify.sh — slow:1.1 was rebuilt after the code change.

set -e

if ! docker image inspect slow:1.1 >/dev/null 2>&1; then
  echo "FAIL: No image slow:1.1 — rebuild after changing app.py."
  echo "      Run: echo \"app version 2\" > /tmp/s221/app.py && docker build -t slow:1.1 /tmp/s221"
  exit 1
fi

echo "PASS: One code change rebuilt everything after COPY — including the expensive install layer."
exit 0
