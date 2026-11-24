#!/bin/bash
# setup.sh — Scenario S4.7.1 "Scan and Fix CVEs"
# Idempotent. Builds a deliberately outdated image to scan.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

# Use docker scout if present; otherwise the lab falls back to inspecting base age
docker scout version >/dev/null 2>&1 && SCOUT=1 || SCOUT=0
echo "scout available: $SCOUT"

mkdir -p /tmp/s471
# Deliberately old base with an old package (typical 'worked in 2021' image)
cat > /tmp/s471/Dockerfile <<'EOF'
FROM alpine:3.13
RUN apk add --no-cache openssl=1.1.1j-r0 2>/dev/null || apk add --no-cache openssl
COPY app.sh /app/
CMD ["sh", "/app/app.sh"]
EOF
cat > /tmp/s471/app.sh <<'EOF'
#!/bin/sh
echo "legacy app"
EOF
docker build -t legacy-app:1.0 /tmp/s471 >/dev/null 2>&1

echo "fixture ready: legacy-app:1.0 on alpine:3.13 (old base)"
