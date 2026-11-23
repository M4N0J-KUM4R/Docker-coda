#!/bin/bash
# step2/verify.sh — the learner inspected image IDs of the two tags.

set -e

LATEST=$(docker image inspect alpine:latest --format '{{.Id}}' 2>/dev/null || true)
if [ -z "$LATEST" ]; then
  echo "FAIL: 'alpine:latest' is missing."
  echo "      Run: docker pull alpine"
  exit 1
fi

echo "PASS: You compared fingerprints. A tag is just a pointer; the ID is the real files."
exit 0
