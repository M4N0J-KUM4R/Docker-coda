#!/bin/bash
# step2/verify.sh — the app image was built and tagged v1.
set -e
if ! docker image inspect s711-web:v1 >/dev/null 2>&1; then
  echo "FAIL: The image s711-web:v1 does not exist." >&2
  echo "      Write the Dockerfile and build it with tag v1 (not latest)." >&2
  exit 1
fi
echo "PASS: Image built, tagged v1. Now run the stack properly."
exit 0
