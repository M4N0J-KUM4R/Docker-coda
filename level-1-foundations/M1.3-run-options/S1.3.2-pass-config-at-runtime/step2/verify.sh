#!/bin/bash
# step2/verify.sh — the learner can run a container whose output depends on -e.

set -e

OUT=$(docker run --rm -e NAME=Check alpine:3.19 sh -c 'echo "Hello, $NAME!"' 2>&1 || true)
if [ "$OUT" != "Hello, Check!" ]; then
  echo "FAIL: Expected 'Hello, Check!' but got: $OUT"
  echo "      Run: docker run --rm -e NAME=Check alpine:3.19 sh -c 'echo \"Hello, \$NAME!\"'"
  exit 1
fi

echo "PASS: Same image, different behaviour — configured at run time with -e."
exit 0
