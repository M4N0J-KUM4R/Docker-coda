#!/bin/bash
# setup.sh — Scenario S2.2.2 "Why Is My Image So Big?"
# Idempotent. Provides a fat Dockerfile to fix.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker pull debian:bookworm-slim >/dev/null 2>&1 || true

mkdir -p /tmp/s222
cat > /tmp/s222/app.sh <<'EOF'
#!/bin/sh
echo "tiny app"
EOF

# A fat Dockerfile (setup provisions files): heavyweight base + install kept in image
cat > /tmp/s222/Dockerfile <<'EOF'
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y curl gcc
COPY app.sh /app/
RUN chmod +x /app/app.sh
CMD ["/app/app.sh"]
EOF

rm -f /tmp/s222/Dockerfile.slim

exit 0
