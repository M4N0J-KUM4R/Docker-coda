#!/bin/bash
# setup.sh — Scenario S2.2.1 "Why Is Every Rebuild So Slow?"
# Idempotent. Provides a SLOW Dockerfile for the learner to fix.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true

mkdir -p /tmp/s221
cat > /tmp/s221/requirements.txt <<'EOF'
flask==3.0.3
EOF
cat > /tmp/s221/app.py <<'EOF'
print("app version 1")
EOF

# The badly-ordered Dockerfile the learner will fix (setup provisions files)
cat > /tmp/s221/Dockerfile <<'EOF'
FROM alpine:3.19
COPY . /app
RUN echo "fake dependency install, takes 2 minutes in real life" && sleep 3
CMD ["sh", "/app/app.py"]
EOF

exit 0
