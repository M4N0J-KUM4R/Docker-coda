#!/bin/bash
# step2/verify.sh — image pushed to the registry and runnable from it.
set -e
if ! curl -s localhost:5000/v2/_catalog 2>/dev/null | grep -q s571-app; then
  echo "FAIL: The registry does not hold s571-app." >&2
  echo "      Run: docker tag s571-app localhost:5000/s571-app:v1 && docker push localhost:5000/s571-app:v1" >&2
  exit 1
fi
LOG=$(docker logs s571-pull 2>&1 | tail -5 || true)
if ! echo "$LOG" | grep -q "hello from the app"; then
  echo "FAIL: The image pulled from the registry did not run." >&2
  echo "      Run: docker run --name s571-pull localhost:5000/s571-app:v1" >&2
  exit 1
fi
echo "PASS: Pushed and pulled. The registry is now the source of truth."
exit 0
