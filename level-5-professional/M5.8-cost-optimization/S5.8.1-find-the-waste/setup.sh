#!/bin/bash
# setup.sh — S5.8.1 "Your Docker Bill Is Too High — Find the Waste"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s581-dead1 s581-dead2 s581-hoarder >/dev/null 2>&1 || true

# record "before" disk usage for the finish check
docker system df > /tmp/s581-before.txt || true

# hoarder 1 and 2: exited containers with big log files
for n in 1 2; do
  docker run -d --name s581-dead$n busybox:latest sh -c 'echo junk > /tmp/f; sleep 3600' >/dev/null
  docker stop -t 0 s581-dead$n >/dev/null
  # grow the log file to a few MB so it is visible in docker system df
  LOGF=$(docker inspect -f '{{.LogPath}}' s581-dead$n)
  head -c 3000000 /dev/zero | tr '\0' 'x' >> "$LOGF" 2>/dev/null || true
done

# hoarder 3: a named volume with 5MB of "old data"
docker volume create s581-old-data >/dev/null
docker run --rm -v s581-old-data:/data busybox:latest sh -c 'dd if=/dev/zero of=/data/blob bs=1M count=5 2>/dev/null' >/dev/null

# hoarder 4: two dangling (untagged) images
docker build -q -t s581-waste1 - <<'INNEREOF' >/dev/null 2>&1
FROM busybox:latest
COPY . /app
INNEREOF
docker tag s581-waste1 s581-waste1:tmp && docker rmi s581-waste1 >/dev/null 2>&1 || true

echo "Lab ready. The waste is in place: dead containers, a fat volume, untagged images."
echo "Baseline saved at /tmp/s581-before.txt"
exit 0
