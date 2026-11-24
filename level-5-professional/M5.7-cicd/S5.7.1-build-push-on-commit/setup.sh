#!/bin/bash
# setup.sh — S5.7.1 "Build and Push on Every Commit"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s571-registry s571-pull >/dev/null 2>&1 || true

rm -rf /tmp/s571-app
mkdir -p /tmp/s571-app
cat > /tmp/s571-app/Dockerfile <<'INNEREOF'
FROM busybox:latest
COPY app.sh /app.sh
CMD ["sh", "/app.sh"]
INNEREOF
cat > /tmp/s571-app/app.sh <<'INNEREOF'
#!/bin/sh
echo "hello from the app"
sleep 3600
INNEREOF

echo "Lab ready. The app source is at /tmp/s571-app."
exit 0
