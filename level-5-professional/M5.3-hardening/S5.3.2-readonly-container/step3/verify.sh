#!/bin/bash
# step3/verify.sh — locked file system, writable /tmp.
set -e
if [ "$(docker inspect -f '{{.HostConfig.ReadonlyRootfs}}' s532-ro 2>/dev/null || true)" != "true" ]; then
  echo "FAIL: s532-ro is not running read-only."
  echo "      Recreate it with --read-only and --tmpfs /tmp:size=16m."
  exit 1
fi
if docker exec s532-ro sh -c 'echo x > /etc/nope' 2>/dev/null; then
  echo "FAIL: /etc is writable — that is the hole we are closing."
  exit 1
fi
if ! docker exec s532-ro sh -c 'echo app-data > /tmp/cache && cat /tmp/cache' 2>/dev/null | grep -q app-data; then
  echo "FAIL: /tmp is not writable."
  echo "      Add --tmpfs /tmp:size=16m to the docker run command."
  exit 1
fi
echo "PASS: Locked file system, one small writable door at /tmp."
exit 0
