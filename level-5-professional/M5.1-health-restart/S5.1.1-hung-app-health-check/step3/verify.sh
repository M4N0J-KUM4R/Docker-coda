#!/bin/bash
# step3/verify.sh — the app is broken and Docker can see it now.
set -e

st=$(docker inspect -f '{{.State.Health.Status}}' s511-app 2>/dev/null || true)
if [ "$st" != "unhealthy" ]; then
  echo "FAIL: s511-app is not unhealthy (status: ${st:-none})."
  echo "      Remove the ready file with docker exec s511-app rm /app-ready, then wait about 8 seconds."
  exit 1
fi
echo "PASS: The app is frozen and Docker now shows it: status is 'unhealthy'."
exit 0
