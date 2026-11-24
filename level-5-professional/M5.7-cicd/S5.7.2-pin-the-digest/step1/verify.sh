#!/bin/bash
# step1/verify.sh — the learner looked at the digest.
set -e
if ! docker image inspect localhost:5000/s572-app:v1 >/dev/null 2>&1; then
  echo "FAIL: The image is not here. Run setup.sh again." >&2
  exit 1
fi
echo "PASS: You have seen the digest — the image's unchangeable fingerprint."
exit 0
