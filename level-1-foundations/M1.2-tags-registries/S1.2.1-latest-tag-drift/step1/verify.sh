#!/bin/bash
# step1/verify.sh — the learner pulled alpine (implicitly :latest) and can see both tags.

set -e

if ! docker image inspect alpine:latest >/dev/null 2>&1; then
  echo "FAIL: No 'alpine:latest' in your local store."
  echo "      Run: docker pull alpine"
  exit 1
fi

echo "PASS: 'alpine' became 'alpine:latest'. An untagged pull always targets the moving tag."
exit 0
