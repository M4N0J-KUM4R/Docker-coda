#!/bin/bash
# setup.sh — S5.7.2 "Pin Your Image by Digest"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s572-app s572-registry >/dev/null 2>&1 || true

rm -rf /tmp/s572-app
mkdir -p /tmp/s572-app
cat > /tmp/s572-app/Dockerfile <<'INNEREOF'
FROM busybox:latest
COPY app.sh /app.sh
CMD ["sh", "/app.sh"]
INNEREOF
cat > /tmp/s572-app/app.sh <<'INNEREOF'
#!/bin/sh
echo "the pinned app is running"
sleep 3600
INNEREOF
cd /tmp/s572-app && docker build -q -t s572-app:v1 . >/dev/null

docker run -d --name s572-registry -p 5000:5000 registry:2 >/dev/null
docker tag s572-app:v1 localhost:5000/s572-app:v1
docker push localhost:5000/s572-app:v1 >/dev/null

rm -f /tmp/s572-app/deploy.env
echo "Lab ready. The image is in the local registry as localhost:5000/s572-app:v1."
exit 0
