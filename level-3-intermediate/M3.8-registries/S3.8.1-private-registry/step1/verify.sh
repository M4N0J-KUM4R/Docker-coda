#!/bin/bash
# step1/verify.sh — the local registry answers on /v2.

set -e

R=$(curl -s --max-time 3 http://127.0.0.1:5000/v2/_catalog 2>&1 || true)
echo "$R" | grep -q "repositories" || {
  echo "FAIL: No registry answering on 127.0.0.1:5000."
  echo "      Run: docker run -d --name registry -p 127.0.0.1:5000:5000 registry:2"
  exit 1
}

echo "PASS: Your own registry is up and speaking the /v2 protocol."
exit 0
