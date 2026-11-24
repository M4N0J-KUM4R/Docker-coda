#!/bin/bash
# step2/verify.sh — the env.list file exists and works.

set -e

[ -f /tmp/s231/env.list ] || {
  echo "FAIL: No /tmp/s231/env.list."
  echo "      Run: printf 'APP_MODE=staging\nAPP_GREETING=hello stage\n' > /tmp/s231/env.list"
  exit 1
}

OUT=$(docker run --rm --env-file /tmp/s231/env.list env-app:1.0 2>&1 || true)
if ! echo "$OUT" | grep -q "mode=staging"; then
  echo "FAIL: --env-file did not feed the app."
  echo "      Check the file has APP_MODE=staging on its own line."
  exit 1
fi

echo "PASS: Config comes from files at run time — one image, every environment."
exit 0
