#!/bin/bash
# step3/verify.sh — the rebuilt image has no DB_PASSWORD baked in.
set -e
if ! docker image inspect s541-clean >/dev/null 2>&1; then
  echo "FAIL: The image s541-clean does not exist." >&2
  echo "      Remove the ENV line from the Dockerfile, rebuild with -t s541-clean." >&2
  exit 1
fi
if docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' s541-clean | grep -q "DB_PASSWORD"; then
  echo "FAIL: s541-clean still has DB_PASSWORD in its environment." >&2
  echo "      Make sure the ENV line is really gone from the Dockerfile, then rebuild." >&2
  exit 1
fi
echo "PASS: The image holds no secrets. Secrets live in env files now."
exit 0
