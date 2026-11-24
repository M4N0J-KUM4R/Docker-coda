#!/bin/bash
# setup.sh — S6.5.1 "The Database Was Slow, Then Everything Died"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s651-db s651-api1 s651-api2 >/dev/null 2>&1 || true
docker network create s651-net >/dev/null 2>&1 || true

rm -rf /tmp/s651
mkdir -p /tmp/s651
cat > /tmp/s651/db.sh <<'INNEREOF'
#!/bin/sh
# "database": answers queries; takes 0.5s per query (it is under-powered)
while true; do
  sleep 0.5
  echo "query answered at $(date +%T)"
done
INNEREOF
cat > /tmp/s651/api.sh <<'INNEREOF'
#!/bin/sh
# "api service": queries the db in a tight retry loop — NO waiting between retries
# (simulated: it cannot know the db is slow, so every attempt it retries at once)
NAME=$1
while true; do
  sleep 2
  echo "$NAME query attempt at $(date +%T)"
  echo "$NAME query timeout, retrying IMMEDIATELY"
done
INNEREOF
for f in db.sh api.sh; do chmod +x /tmp/s651/$f; done
cat > /tmp/s651/Dockerfile <<'INNEREOF'
FROM busybox:latest
COPY api.sh /api.sh
CMD ["sh", "/api.sh"]
INNEREOF
cd /tmp/s651 && docker build -q -t s651-api . >/dev/null

# the db: no cpu limit (it is slow and unbounded)
docker run -d --name s651-db -v /tmp/s651:/host busybox:latest sh -c 'sh /host/db.sh' >/dev/null
# two apis: tight retry loops
docker run -d --name s651-api1 s651-api sh /api.sh api1 >/dev/null
docker run -d --name s651-api2 s651-api sh /api.sh api2 >/dev/null

echo "Lab ready. One db, two api services, one shared host. The cascade is armed."
exit 0
