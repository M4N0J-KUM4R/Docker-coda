#!/bin/bash
# step4/verify.sh — backup habit demonstrated; lab cleaned.

set -e

docker volume inspect s451-backup >/dev/null 2>&1 || {
  echo "FAIL: No backup volume was created — the backup habit is the point of step 4."
  echo "      Run: docker run --rm -v s451-data:/data:ro -v s451-backup:/backup alpine:3.19 tar czf /backup/data.tar.gz -C /data ."
  exit 1
}

for v in s451-data s451-rescue; do
  docker volume inspect $v >/dev/null 2>&1 && {
    echo "FAIL: Lab volume $v still exists. Clean: docker volume rm $v"
    exit 1
  }
done

echo "PASS: Data incident closed. Freeze, rescue, rebuild, backup, prevent."
exit 0
