#!/bin/bash
# setup.sh — S5.6.1 "Roll Back in Under 60 Seconds"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s561-app >/dev/null 2>&1 || true

rm -rf /tmp/s561-app
mkdir -p /tmp/s561-app
cat > /tmp/s561-app/Dockerfile <<'INNEREOF'
FROM busybox:latest
COPY app.sh /app.sh
CMD ["sh", "/app.sh"]
INNEREOF
cat > /tmp/s561-app/app.sh <<'INNEREOF'
#!/bin/sh
VERSION_FILE=/version.txt
echo "serving version: $(cat $VERSION_FILE)"
# v2 has a bug: it crashes on start
if grep -q v2 $VERSION_FILE; then
  echo "boom: bug in v2, crashing on purpose" >&2
  exit 1
fi
sleep 3600
INNEREOF
echo "v1" > /tmp/s561-app/version.txt
cd /tmp/s561-app && docker build -q -t s561-app:v1 . >/dev/null
echo "v2" > /tmp/s561-app/version.txt
docker build -q -t s561-app:v2 . >/dev/null

echo "Lab ready. Images s561-app:v1 and s561-app:v2 are built."
exit 0
