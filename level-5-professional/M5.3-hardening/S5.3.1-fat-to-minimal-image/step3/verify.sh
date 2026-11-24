#!/bin/bash
# step3/verify.sh — the slim image runs and the Dockerfile follows the rules.
set -e
out=$(docker run --rm s531-slim 2>/dev/null || true)
if ! echo "$out" | grep -q "hello from a small image"; then
  echo "FAIL: s531-slim does not print the app output."
  echo "      Check the COPY path and CMD in /tmp/s531-app/Dockerfile."
  exit 1
fi
if grep -qE "apt-get install" /tmp/s531-app/Dockerfile; then
  echo "FAIL: The Dockerfile still installs packages."
  echo "      A runtime image should not carry vim/curl/wget."
  exit 1
fi
echo "PASS: Small image, working app, no junk inside."
exit 0
