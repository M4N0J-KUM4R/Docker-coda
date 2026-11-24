#!/bin/bash
# setup.sh — S7.1.1 "Build It"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s711-web >/dev/null 2>&1 || true
docker network rm s711-net >/dev/null 2>&1 || true
docker volume rm s711-data >/dev/null 2>&1 || true

rm -rf /tmp/s711-app
mkdir -p /tmp/s711-app/site
cat > /tmp/s711-app/site/index.html <<'INNEREOF'
<h1>The Shop</h1>
<p>A tiny web app that pays for itself.</p>
INNEREOF
cat > /tmp/s711-app/start.sh <<'INNEREOF'
#!/bin/sh
# a minimal "web app": serves the site directory over HTTP on port 8000
cd /site && httpd -f -p 8000 -h /site
INNEREOF
chmod +x /tmp/s711-app/start.sh

echo "Lab ready. App source at /tmp/s711-app. The rest is up to you."
exit 0
