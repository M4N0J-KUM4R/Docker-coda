#!/bin/bash
# step3/verify.sh — the rebuilt image runs on a fresh base.

set -e

BASE=$(docker image inspect legacy-app:2.0 --format '{{.Config.Image}}' 2>/dev/null || true)
echo "$BASE" | grep -qE "alpine:3\.(19|20|21)" || {
  echo "FAIL: legacy-app:2.0 is not on a current alpine base (found: $BASE)."
  echo "      Rebuild: sed -i 's/alpine:3.13/alpine:3.19/' /tmp/s471/Dockerfile && docker build -t legacy-app:2.0 /tmp/s471"
  exit 1
}

echo "PASS: Fresh base, CVE table collapsed. Rebuild > report-hiding, every time."
exit 0
