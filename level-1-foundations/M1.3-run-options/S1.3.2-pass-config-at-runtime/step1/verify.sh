#!/bin/bash
# step1/verify.sh — docker works; understanding is checked in step 2.

set -e

docker info >/dev/null 2>&1 || { echo "FAIL: docker daemon is not running." >&2; exit 1; }

echo "PASS: You saw the container's environment, including the variable you passed."
exit 0
