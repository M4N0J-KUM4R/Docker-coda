#!/bin/bash
# setup.sh — S6.3.1 "Memory Climbs Steadily. The Host OOMs Eventually."
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s631-worker >/dev/null 2>&1 || true

rm -rf /tmp/s631-app
mkdir -p /tmp/s631-app
cat > /tmp/s631-app/leak.sh <<'INNEREOF'
#!/bin/sh
# "worker" that leaks: grows a string in memory forever
x=y
while :; do
  x="$x$x"
  sleep 1
done
INNEREOF
cat > /tmp/s631-app/Dockerfile <<'INNEREOF'
FROM busybox:latest
COPY leak.sh /leak.sh
CMD ["sh", "/leak.sh"]
INNEREOF
cd /tmp/s631-app && docker build -q -t s631-worker . >/dev/null

docker run -d --name s631-worker s631-worker >/dev/null
echo "Lab ready. The worker s631-worker is running — with no limits, just like in production."
exit 0
