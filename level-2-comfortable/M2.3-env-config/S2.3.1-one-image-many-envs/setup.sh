#!/bin/bash
# setup.sh — Scenario S2.3.1 "One Image, Every Environment"
# Idempotent. Provides an app that reads config from environment variables.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true

mkdir -p /tmp/s231
cat > /tmp/s231/Dockerfile <<'EOF'
FROM alpine:3.19
ENV APP_MODE=development \
    APP_GREETING="hello"
COPY app.sh /app/
RUN chmod +x /app/app.sh
ENTRYPOINT ["/app/app.sh"]
EOF

cat > /tmp/s231/app.sh <<'EOF'
#!/bin/sh
echo "mode=$APP_MODE greeting=$APP_GREETING"
EOF

docker rm -f envdev envprod envtest 2>/dev/null || true

exit 0
