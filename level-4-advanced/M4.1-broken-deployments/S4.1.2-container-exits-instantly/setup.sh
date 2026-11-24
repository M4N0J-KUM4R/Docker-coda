#!/bin/bash
# setup.sh — Scenario S4.1.2 "The Container Starts and Immediately Exits"
# Idempotent. Provides three exiting images for the three classic causes.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true

mkdir -p /tmp/s412
# Cause A: crash on startup (command fails)
cat > /tmp/s412/Dockerfile.a <<'EOF'
FROM alpine:3.19
CMD ["/bin/sh", "-c", "echo booting; cat /nonexistent-config; echo unreachable"]
EOF
# Cause B: nothing to run (no long-lived process)
cat > /tmp/s412/Dockerfile.b <<'EOF'
FROM alpine:3.19
CMD ["echo", "done, bye"]
EOF
# Cause C: entrypoint typo (file not found)
cat > /tmp/s412/Dockerfile.c <<'EOF'
FROM alpine:3.19
ENTRYPOINT ["/usr/bin/servr"]
EOF

for x in a b c; do docker build -t crash-$x /tmp/s412 -f /tmp/s412/Dockerfile.$x >/dev/null 2>&1; done

docker rm -f crasher 2>/dev/null || true

exit 0
