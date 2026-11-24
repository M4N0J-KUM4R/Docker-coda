#!/bin/bash
# step2/verify.sh — v2 runs next to v1.
set -e
if ! docker ps --filter name=s551-v1 --filter status=running | grep -q s551-v1; then
  echo "FAIL: s551-v1 is not running. Keep the old version up." >&2
  echo "      Run setup.sh again to rebuild the lab, then do not stop v1." >&2
  exit 1
fi
if ! docker ps --filter name=s551-v2 --filter status=running | grep -q s551-v2; then
  echo "FAIL: s551-v2 is not running." >&2
  echo "      Run: docker run -d --name s551-v2 --network s551-net s551-web:v2" >&2
  exit 1
fi
echo "PASS: Two versions run side by side. Now move the traffic."
exit 0
