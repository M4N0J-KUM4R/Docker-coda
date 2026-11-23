#!/bin/bash
# setup.sh — Scenario S1.6.1 "Open the Port" (Level 1 capstone)
# Idempotent.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull nginx:alpine >/dev/null 2>&1 || true
docker pull alpine:3.19 >/dev/null 2>&1 || true
docker rm -f site weblocked 2>/dev/null || true

# A custom welcome page the learner will publish (created by setup, per patterns)
mkdir -p /tmp/s161-html
cat > /tmp/s161-html/index.html <<'EOF'
<!doctype html><html><body><h1>Level 1 complete!</h1><p>You opened the port.</p></body></html>
EOF

exit 0
