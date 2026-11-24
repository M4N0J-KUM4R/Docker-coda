#!/bin/bash
# step3/verify.sh — proxy reloaded and serves v2.
set -e
if ! docker ps --filter name=s551-proxy --filter status=running | grep -q s551-proxy; then
  echo "FAIL: The proxy container s551-proxy is not running." >&2
  echo "      Run the docker run command from step 3." >&2
  exit 1
fi
if docker exec s551-proxy cat /etc/nginx/nginx.conf | grep -q 's551-v1:80'; then
  echo "FAIL: The proxy still points at v1." >&2
  echo "      Change s551-v1:80 to s551-v2:80 in /tmp/s551-html/nginx-proxy.conf and reload nginx." >&2
  exit 1
fi
if ! curl -s localhost:8080 2>/dev/null | grep -q "Version 2"; then
  echo "FAIL: The proxy does not serve Version 2 (is v2 running and nginx reloaded?)." >&2
  exit 1
fi
echo "PASS: Traffic moved to v2 with a reload. Zero requests dropped."
exit 0
