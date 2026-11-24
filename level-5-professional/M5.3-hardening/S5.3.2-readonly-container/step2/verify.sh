#!/bin/bash
# step2/verify.sh — the read-only container rejects writes.
set -e
if [ "$(docker inspect -f '{{.HostConfig.ReadonlyRootfs}}' s532-ro 2>/dev/null || true)" != "true" ]; then
  echo "FAIL: s532-ro is not read-only."
  echo "      Run it with --read-only like in step 2."
  exit 1
fi
if docker exec s532-ro sh -c 'echo test > /etc/wtest' 2>/dev/null; then
  echo "FAIL: s532-ro still accepts writes to /etc."
  exit 1
fi
echo "PASS: The file system is read-only — writes are refused."
exit 0
