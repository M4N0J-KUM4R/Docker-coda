#!/bin/bash
# setup.sh — S5.5.2 "Rolling Update with a Health Gate"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s552-good s552-bad s552-cand >/dev/null 2>&1 || true
docker network create s552-net >/dev/null 2>&1 || true

rm -rf /tmp/s552-app
mkdir -p /tmp/s552-app
cat > /tmp/s552-app/Dockerfile.good <<'INNEREOF'
FROM nginx:alpine
COPY site.html /usr/share/nginx/html/index.html
COPY healthz /usr/share/nginx/html/healthz
HEALTHCHECK --interval=2s --timeout=1s --retries=3 CMD wget -q -O /dev/null http://localhost/healthz || exit 1
INNEREOF
cat > /tmp/s552-app/Dockerfile.broken <<'INNEREOF'
FROM nginx:alpine
COPY site.html /usr/share/nginx/html/index.html
HEALTHCHECK --interval=2s --timeout=1s --retries=3 CMD wget -q -O /dev/null http://localhost/healthz || exit 1
INNEREOF
echo "<h1>good build</h1>" > /tmp/s552-app/site.html
echo "ok" > /tmp/s552-app/healthz
cd /tmp/s552-app
docker build -q -f Dockerfile.good -t s552-web:good . >/dev/null
# the "broken" build: the app runs, but its /healthz page is missing, so the check always fails
docker build -q -f Dockerfile.broken -t s552-web:broken . >/dev/null

echo "Lab ready. Images s552-web:good and s552-web:broken are built."
exit 0
