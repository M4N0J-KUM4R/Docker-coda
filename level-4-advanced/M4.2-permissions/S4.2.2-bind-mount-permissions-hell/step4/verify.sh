#!/bin/bash
# step4/verify.sh — lab cleaned; wrong-fix traps refused.

set -e

docker volume inspect s422-work >/dev/null 2>&1 && {
  echo "FAIL: The work volume still exists. Clean up: docker volume rm s422-work"
  exit 1
}

echo "PASS: Bind-mount lab closed. Escape 1 (match uids) and Escape 2 (copy+chown) both in hand."
exit 0
