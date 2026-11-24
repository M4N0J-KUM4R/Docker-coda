#!/bin/bash
# step2/verify.sh — the changes were copied out to /tmp.

set -e

[ -f /tmp/hotfix-index.html ] || {
  echo "FAIL: /tmp/hotfix-index.html not found."
  echo "      Run: docker cp hotfix-web:/usr/share/nginx/html/index.html /tmp/hotfix-index.html"
  exit 1
}

grep -q "HOTFIXED" /tmp/hotfix-index.html || {
  echo "FAIL: The copied file does not contain the hotfix — wrong file copied?"
  exit 1
}

echo "PASS: Evidence rescued from the throwaway layer. Now it can become a real fix."
exit 0
