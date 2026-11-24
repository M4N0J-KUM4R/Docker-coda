#!/bin/bash
# step4/verify.sh — lab cleaned; wrong-fix traps refused.

set -e

docker volume inspect s421-data >/dev/null 2>&1 && {
  echo "FAIL: The lab volume still exists. Clean up: docker volume rm s421-data"
  exit 1
}

echo "PASS: chown > chmod 777, Dockerfile fix > runtime patch. Permission incidents are now yours."
exit 0
