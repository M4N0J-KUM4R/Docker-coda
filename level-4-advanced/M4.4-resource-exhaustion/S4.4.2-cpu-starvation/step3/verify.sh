#!/bin/bash
# step3/verify.sh — the hog is caged at a fair share.

set -e

CPU=$(docker inspect hog --format '{{.HostConfig.NanoCpus}}' 2>/dev/null || true)
if [ -z "$CPU" ] || [ "$CPU" = "0" ]; then
  echo "FAIL: hog is uncaged."
  echo "      Run: docker rm -f hog && docker run -d --name hog --cpus 0.25 alpine:3.19 sh -c 'while :; do :; done'"
  exit 1
fi

S=$(docker inspect -f '{{.State.Running}}' hog 2>/dev/null || true)
[ "$S" = "true" ] || { echo "FAIL: hog is not running." >&2; exit 1; }

echo "PASS: Fair share enforced — the batch job works, the neighbours breathe."
exit 0
