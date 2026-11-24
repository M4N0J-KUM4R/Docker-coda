#!/bin/bash
# setup.sh — S5.5.1 "Deploy Without Dropping a Single Request"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s551-v1 s551-v2 s551-proxy >/dev/null 2>&1 || true
docker network create s551-net >/dev/null 2>&1 || true

rm -rf /tmp/s551-html
mkdir -p /tmp/s551-html
cat > /tmp/s551-html/Dockerfile <<'INNEREOF'
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
INNEREOF
echo "<h1>Version 1</h1>" > /tmp/s551-html/index.html
cd /tmp/s551-html && docker build -q -t s551-web:v1 . >/dev/null
echo "<h1>Version 2</h1>" > /tmp/s551-html/index.html
docker build -q -t s551-web:v2 . >/dev/null

cat > /tmp/s551-html/nginx-proxy.conf <<'INNEREOF'
events {}
http {
  server {
    listen 80;
    location / { proxy_pass http://web-upstream; }
  }
  upstream web-upstream {
    server s551-v1:80;
  }
}
INNEREOF

docker run -d --name s551-v1 --network s551-net s551-web:v1 >/dev/null
echo "Lab ready. The old way is one container: s551-v1 serving Version 1."
exit 0
