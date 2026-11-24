#!/bin/bash
# step3/verify.sh — the leaker is now caged.

set -e

MEM=$(docker inspect tenant-leak --format '{{.HostConfig.Memory}}' 2>/dev/null || true)
[ -n "$MEM" ] || { echo "FAIL: tenant-leak missing." >&2; exit 1; }
[ "$MEM" != "0" ] || {
  echo "FAIL: tenant-leak is still uncaged."
  echo "      Run: docker rm -f tenant-leak && docker run -d --name tenant-leak --memory 256m alpine:3.19 sh -c 'sleep 1000'"
  exit 1
}

echo "PASS: Contained. The kernel will stop the leaker at 256m — neighbours are safe."
exit 0
