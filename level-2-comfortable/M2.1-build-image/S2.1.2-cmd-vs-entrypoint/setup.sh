#!/bin/bash
# setup.sh — Scenario S2.1.2 "CMD vs ENTRYPOINT"
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
mkdir -p /tmp/s212

# Two tiny recipes the learner will build
cat > /tmp/s212/Dockerfile.cmd <<'EOF'
FROM alpine:3.19
CMD ["echo", "hello from CMD"]
EOF

rm -f /tmp/s212/Dockerfile.entrypoint

docker rm -f cmd-img ep-img 2>/dev/null || true

exit 0
