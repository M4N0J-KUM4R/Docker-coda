#!/bin/bash
# step1/verify.sh — the leaking image was built and the secret read from it.
set -e
if ! docker image inspect s541-leaky >/dev/null 2>&1; then
  echo "FAIL: The image s541-leaky does not exist." >&2
  echo "      Run: cd /tmp/s541-app && docker build -t s541-leaky ." >&2
  exit 1
fi
if ! docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' s541-leaky | grep -q "DB_PASSWORD"; then
  echo "FAIL: The image does not show the baked-in password." >&2
  echo "      Run the docker inspect command from step 1 and look for DB_." >&2
  exit 1
fi
echo "PASS: You pulled a password out of an image with one command. That is the leak."
exit 0
