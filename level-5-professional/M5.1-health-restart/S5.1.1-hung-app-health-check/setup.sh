#!/bin/bash
# setup.sh — S5.1.1 "The App Is Up but Nobody Is Home"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s511-app >/dev/null 2>&1 || true

# A tiny fake app: it touches /app-ready, then sleeps. The ready file is how we know it works.
mkdir -p /tmp/s511
cat > /tmp/s511/start.sh <<'EOF'
#!/bin/sh
touch /app-ready
sleep infinity
EOF
chmod +x /tmp/s511/start.sh

echo "Lab ready. The app container is NOT running yet — that is your first job in step 1."
exit 0
