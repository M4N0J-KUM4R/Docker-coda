#!/bin/bash
# step2/verify.sh — a verified backup exists.

set -e

B=$(ls /tmp/s452-backups/orders-*.tar.gz 2>/dev/null | head -1)
[ -n "$B" ] || {
  echo "FAIL: No backup archive in /tmp/s452-backups."
  echo "      Run: docker run --rm -v s452-orders:/data:ro -v /tmp/s452-backups:/backup alpine:3.19 tar czf /backup/orders.tar.gz -C /data ."
  exit 1
}

tar tzf "$B" | grep -q "order-2001.txt" || {
  echo "FAIL: The archive does not contain order-2001.txt — wrong volume or broken tar."
  exit 1
}

echo "PASS: Backup taken AND verified (file list checked). A backup is a restore you have tested."
exit 0
