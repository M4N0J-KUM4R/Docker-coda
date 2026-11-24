#!/bin/bash
# setup.sh — S6.4.1 "One in Ten Requests Fails. Reproduce It Locally."
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s641-server >/dev/null 2>&1 || true

rm -rf /tmp/s641-app
mkdir -p /tmp/s641-app
cat > /tmp/s641-app/server.sh <<'INNEREOF'
#!/bin/sh
# tiny HTTP "server": answers one request per invocation, then exits
while true; do
  # 10% of requests "fail" (500), the rest succeed (200)
  if [ $((RANDOM % 10)) -eq 0 ]; then
    echo "HTTP/1.1 500 Internal Server Error" | nc -l -p 8080 2>/dev/null || break
    echo "$(date +%T) 500" >> /tmp/s641-app/server.log
  else
    printf 'HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nok' | nc -l -p 8080 2>/dev/null || break
    echo "$(date +%T) 200" | cat >> /tmp/s641-app/server.log
  fi
done
INNEREOF
cat > /tmp/s641-app/Dockerfile <<'INNEREOF'
FROM busybox:latest
COPY server.sh /server.sh
CMD ["sh", "/server.sh"]
INNEREOF
cd /tmp/s641-app && docker build -q -t s641-server . >/dev/null
docker run -d --name s641-server -p 8080:8080 -v /tmp/s641-app:/tmp/s641-app s641-server >/dev/null
echo "Lab ready. The checkout server s641-server is listening on port 8080. It is NOT fully honest with you."
exit 0
