#!/bin/bash
# step3/verify.sh — db capped, apis back off, everything recovers.
set -e
if ! docker ps --filter name=s651-db --filter status=running | grep -q s651-db; then
  echo "FAIL: s651-db is not running." >&2
  exit 1
fi
CPUS=$(docker inspect -f '{{.HostConfig.NanoCpus}}' s651-db)
if [ "$CPUS" = "0" ] || [ -z "$CPUS" ]; then
  echo "FAIL: The db still has no CPU limit." >&2
  echo "      Recreate it with --cpus 0.5." >&2
  exit 1
fi
if ! grep -q "sleep 5" /tmp/s651/api.sh; then
  echo "FAIL: The api script still retries without waiting." >&2
  echo "      Add a backoff sleep after the failed attempt." >&2
  exit 1
fi
if ! docker ps --filter name=s651-api1 --filter status=running | grep -q s651-api1; then
  echo "FAIL: api1 is not running after the fix." >&2
  exit 1
fi
echo "PASS: Cascade disarmed — capped victim, backing-off clients, all services up."
exit 0
