#!/bin/bash
# step1/verify.sh — the drift has happened: shop-api:latest != alpine:3.19 anymore.

set -e

A=$(docker image inspect shop-api:latest --format '{{.Id}}' 2>/dev/null || true)
B=$(docker image inspect alpine:3.19 --format '{{.Id}}' 2>/dev/null || true)

if [ -z "$A" ]; then
  echo "FAIL: No image shop-api:latest. Re-run scenario setup."
  exit 1
fi

if [ "$A" = "$B" ]; then
  echo "FAIL: shop-api:latest still points at alpine:3.19 — the drift has not been simulated yet."
  echo "      Tag a different image over it (see the tag command in step 1)."
  exit 1
fi

echo "PASS: Drift reproduced — same tag, different files. 'Nothing changed' was never true."
exit 0
