#!/bin/bash
# step2/verify.sh — deploy.env holds a full digest reference.
set -e
if [ ! -s /tmp/s572-app/deploy.env ]; then
  echo "FAIL: /tmp/s572-app/deploy.env is missing or empty." >&2
  echo "      Save the digest into it with the step 2 commands." >&2
  exit 1
fi
if ! grep -Eq 'IMAGE=.+@sha256:[0-9a-f]{64}' /tmp/s572-app/deploy.env; then
  echo "FAIL: deploy.env does not contain a full digest reference." >&2
  echo "      It must look like: IMAGE=localhost:5000/s572-app@sha256:<64 hex chars>" >&2
  exit 1
fi
echo "PASS: The deploy file pins the exact image by digest."
exit 0
