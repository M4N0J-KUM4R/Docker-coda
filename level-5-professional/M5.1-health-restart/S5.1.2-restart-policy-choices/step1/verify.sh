#!/bin/bash
# step1/verify.sh — the web server was killed and came back on its own.
set -e

st=$(docker inspect -f '{{.State.Running}}' s512-web 2>/dev/null || true)
if [ "$st" != "true" ]; then
  echo "FAIL: s512-web is not running."
  echo "      Start it with --restart always like in step 1."
  exit 1
fi
rc=$(docker inspect -f '{{.RestartCount}}' s512-web)
if [ "$rc" = "0" ]; then
  echo "FAIL: s512-web never restarted. Kill it with: docker kill s512-web"
  exit 1
fi
echo "PASS: You killed the web server and Docker brought it back (restart count: $rc)."
exit 0
