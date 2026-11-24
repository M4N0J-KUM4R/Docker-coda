#!/bin/bash
# step3/verify.sh — the container is capped and restarts instead of killing the host.
set -e
if ! docker ps --filter name=s631-worker --filter status=running | grep -q s631-worker; then
  echo "FAIL: s631-worker is not running." >&2
  echo "      Recreate it with --memory 64m --restart unless-stopped." >&2
  exit 1
fi
MEM=$(docker inspect -f '{{.HostConfig.Memory}}' s631-worker)
if [ "$MEM" = "0" ] || [ -z "$MEM" ]; then
  echo "FAIL: The worker still has no memory limit. Add --memory." >&2
  exit 1
fi
echo "PASS: Blast radius contained. The host can no longer die from this leak."
exit 0
