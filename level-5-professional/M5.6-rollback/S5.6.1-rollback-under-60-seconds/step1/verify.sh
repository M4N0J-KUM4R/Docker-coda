#!/bin/bash
# step1/verify.sh — v1 is running, tagged.
set -e
if ! docker ps --filter name=s561-app --filter status=running | grep -q s561-app:v1; then
  echo "FAIL: s561-app is not running from the s561-app:v1 image." >&2
  echo "      Run: docker run -d --name s561-app s561-app:v1" >&2
  exit 1
fi
echo "PASS: v1 is in production. Now deploy v2 and see it break."
exit 0
