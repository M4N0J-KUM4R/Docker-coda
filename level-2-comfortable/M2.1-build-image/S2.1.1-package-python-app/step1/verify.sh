#!/bin/bash
# step1/verify.sh — a Dockerfile exists in the app folder with the needed instructions.

set -e

D=/tmp/s211-app/Dockerfile
if [ ! -f "$D" ]; then
  echo "FAIL: No Dockerfile in /tmp/s211-app."
  echo "      Create /tmp/s211-app/Dockerfile starting with: FROM python:3.11-slim"
  exit 1
fi

for kw in FROM WORKDIR COPY RUN CMD; do
  if ! grep -q "^$kw" "$D"; then
    echo "FAIL: Your Dockerfile has no $kw instruction."
    echo "      It needs FROM, WORKDIR, COPY, RUN and CMD."
    exit 1
  fi
done

echo "PASS: Dockerfile looks right — a recipe with a base, files, install and start command."
exit 0
