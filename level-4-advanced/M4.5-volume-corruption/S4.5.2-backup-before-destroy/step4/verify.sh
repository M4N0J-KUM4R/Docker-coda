#!/bin/bash
# step4/verify.sh — ritual completed; lab cleaned.

set -e

docker volume inspect s452-cache >/dev/null 2>&1 && {
  echo "FAIL: The junk volume still exists — destroy it by name: docker volume rm s452-cache"
  exit 1
}

[ -d /tmp/s452-backups ] && {
  echo "FAIL: Backup folder left behind. Clean: rm -rf /tmp/s452-backups"
  exit 1
}

echo "PASS: The pre-destroy ritual is yours: inventory, backup, verify, rehearse, destroy by name."
exit 0
