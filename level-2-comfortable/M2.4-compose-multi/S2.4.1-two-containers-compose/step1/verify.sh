#!/bin/bash
# step1/verify.sh — compose.yaml exists with the two services.

set -e

F=/tmp/s241/compose.yaml
[ -f "$F" ] || {
  echo "FAIL: No /tmp/s241/compose.yaml."
  echo "      Create it with services: web (nginx:alpine) and cache (redis:alpine)."
  exit 1
}

grep -q "web" "$F" && grep -q "cache" "$F" || {
  echo "FAIL: compose.yaml must define services 'web' and 'cache'."
  exit 1
}

echo "PASS: The whole app is described in one file."
exit 0
