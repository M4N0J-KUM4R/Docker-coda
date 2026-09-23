#!/bin/bash
# step1/verify.sh — verify the learner read at least one container's logs.
# We check that logs-nginx exists and produces expected output, AND that logs-hello exists.

set -e

# 1. logs-nginx must exist and be running
if ! docker inspect logs-nginx >/dev/null 2>&1; then
  echo "FAIL: Container 'logs-nginx' doesn't exist. Re-run setup.sh."
  exit 1
fi
NGINX_STATUS=$(docker inspect -f '{{.State.Status}}' logs-nginx 2>/dev/null)
if [ "$NGINX_STATUS" != "running" ]; then
  echo "FAIL: Container 'logs-nginx' is '$NGINX_STATUS'. Expected: running."
  echo "      Run: docker start logs-nginx"
  exit 1
fi

# 2. logs-nginx logs must contain nginx startup text
NGINX_LOGS=$(docker logs logs-nginx 2>&1 || true)
if ! echo "$NGINX_LOGS" | grep -q "docker-entrypoint.sh"; then
  echo "FAIL: The logs of 'logs-nginx' don't contain the expected nginx startup text."
  echo "      Try: docker logs logs-nginx"
  exit 1
fi

# 3. logs-hello must exist (it's stopped)
if ! docker inspect logs-hello >/dev/null 2>&1; then
  echo "FAIL: Container 'logs-hello' doesn't exist. Re-run setup.sh."
  exit 1
fi

# 4. logs-hello logs must contain "Hello from Docker"
HELLO_LOGS=$(docker logs logs-hello 2>&1 || true)
if ! echo "$HELLO_LOGS" | grep -q "Hello from Docker"; then
  echo "FAIL: The logs of 'logs-hello' don't contain 'Hello from Docker'."
  echo "      Try: docker logs logs-hello"
  exit 1
fi

echo "PASS: You read the logs of both a running container (logs-nginx) and a stopped container (logs-hello)."
exit 0
