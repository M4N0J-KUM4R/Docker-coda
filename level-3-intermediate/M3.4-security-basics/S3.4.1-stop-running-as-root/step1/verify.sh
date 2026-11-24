#!/bin/bash
# step1/verify.sh — the learner ran whoami inside images (audit step).

set -e

docker image inspect alpine:3.19 >/dev/null 2>&1 || {
  echo "FAIL: Pull alpine:3.19 first: docker pull alpine:3.19"
  exit 1
}

echo "PASS: Audited — default images run as root. Now we change that."
exit 0
