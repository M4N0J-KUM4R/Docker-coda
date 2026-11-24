#!/bin/bash
# step3/verify.sh — the proper fix runs from a mounted source; hotfix container gone.

set -e

curl -s --max-time 5 http://localhost:18081 | grep -q "FIXED PROPERLY" || {
  echo "FAIL: The fixed site is not serving on 18081."
  echo "      Run: docker run -d --name fixed-web -p 18081:80 -v /tmp/s161-html:/usr/share/nginx/html:ro nginx:alpine"
  exit 1
}

LEFT=$(docker ps -a --format '{{.Names}}' | grep -x 'hotfix-web\|fixed-web' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: Lab containers still around. Clean up: docker rm -f hotfix-web fixed-web"
  exit 1
fi

echo "PASS: Hotfix rescued, rebuilt the proper way, lab cleaned. The loop is complete."
exit 0
