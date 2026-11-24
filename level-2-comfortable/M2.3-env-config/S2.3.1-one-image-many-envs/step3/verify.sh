#!/bin/bash
# step3/verify.sh — understanding step: the image's Env is inspectable (that is the lesson).

set -e

ENVJSON=$(docker image inspect env-app:1.0 --format '{{json .Config.Env}}' 2>/dev/null || true)
if ! echo "$ENVJSON" | grep -q "APP_MODE"; then
  echo "FAIL: Could not read ENV from the image."
  echo "      Run: docker image inspect env-app:1.0 --format '{{json .Config.Env}}'"
  exit 1
fi

echo "PASS: You saw the image's settings are public to anyone holding it. Secrets stay out of ENV."
exit 0
