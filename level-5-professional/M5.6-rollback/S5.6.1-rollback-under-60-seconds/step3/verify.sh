#!/bin/bash
# step3/verify.sh — v1 is back and serving.
set -e
if ! docker ps --filter name=s561-app --filter status=running | grep -q s561-app:v1; then
  echo "FAIL: s561-app is not running the v1 image." >&2
  echo "      Roll back: docker rm -f s561-app && docker run -d --name s561-app s561-app:v1" >&2
  exit 1
fi
if ! docker logs s561-app 2>/dev/null | grep -q "version: v1"; then
  echo "FAIL: The app is not serving v1." >&2
  exit 1
fi
echo "PASS: Rolled back to v1. Production is safe — and it took under a minute."
exit 0
