#!/bin/bash
# step1/verify.sh — the learner inspected the legacy image's age/base.

set -e

BASE=$(docker image inspect legacy-app:1.0 --format '{{.Config.Image}}' 2>/dev/null || true)
echo "$BASE" | grep -q "alpine:3.13" || {
  echo "FAIL: legacy-app:1.0 not found or base changed. Re-run scenario setup."
  exit 1
}

echo "PASS: Base identified — alpine:3.13, years out of support. The scanner will agree."
exit 0
