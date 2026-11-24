#!/bin/bash
# setup.sh — S6.1.1 "The Crash-Loop Mystery"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s611-payments >/dev/null 2>&1 || true

rm -rf /tmp/s611-app
mkdir -p /tmp/s611-app
cat > /tmp/s611-app/config.env <<'INNEREOF'
PAYMENTS_MODE=live
PAYMENTS_TIMEOUT=30
PAYMENTS_RETYR=3
INNEREOF
cat > /tmp/s611-app/app.sh <<'INNEREOF'
#!/bin/sh
# payments service (simplified)
CONFIG=/tmp/s611-app/config.env
[ -f "$CONFIG" ] || { echo "fatal: config missing"; exit 1; }
# exit 1 if the config has a typo in a required key
grep -q '^PAYMENTS_RETRY=' "$CONFIG" || { echo "fatal: config check failed: missing PAYMENTS_RETRY"; exit 1; }
echo "payments service up, mode=$(grep PAYMENTS_MODE "$CONFIG" | cut -d= -f2)"
sleep 3600
INNEREOF
cat > /tmp/s611-app/Dockerfile <<'INNEREOF'
FROM busybox:latest
COPY app.sh /app.sh
CMD ["sh", "/app.sh"]
INNEREOF
cd /tmp/s611-app && docker build -q -t s611-payments . >/dev/null

# "production": it crashed three times in the last hour (restart-loop leftovers)
docker run -d --name s611-payments -v /tmp/s611-app:/tmp/s611-app s611-payments >/dev/null || true

echo "Lab ready. The payments container exists. Good luck."
exit 0
