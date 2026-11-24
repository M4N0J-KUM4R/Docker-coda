#!/bin/bash
# setup.sh — S5.4.1 "The Password Is in the Image"
# Lab only: the "passwords" below are fake placeholder strings, safe to commit.
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s541-app >/dev/null 2>&1 || true
rm -rf /tmp/s541-app
mkdir -p /tmp/s541-app
cat > /tmp/s541-app/Dockerfile <<'EOF'
FROM busybox:latest
# the old, bad way: a secret baked into the image (this is the fake lab secret)
ENV DB_PASSWORD=old-leaked-placeholder
CMD ["sh", "-c", "echo app started; it reads the password from its environment"]
EOF
# The rotation: what the password becomes after the leak (also a fake placeholder).
rm -f /tmp/s541-app/app.env
umask 177
cat > /tmp/s541-app/app.env <<'EOF'
# fake lab secret — in real life this file never goes into git
DB_PASSWORD=new-rotated-placeholder
EOF

echo "Lab ready. The leaking Dockerfile is at /tmp/s541-app/Dockerfile."
exit 0
