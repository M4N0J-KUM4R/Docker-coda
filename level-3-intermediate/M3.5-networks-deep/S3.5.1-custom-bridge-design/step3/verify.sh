#!/bin/bash
# step3/verify.sh — design torn down cleanly.

set -e

LEFT=$(docker ps -a --format '{{.Names}}' | grep -E '^(db|api|frontend)$' || true)
if [ -n "$LEFT" ]; then
  echo "FAIL: Lab containers still present."
  echo "      Clean up: docker rm -f db api frontend && docker network rm frontend-net backend-net"
  exit 1
fi

echo "PASS: Wall, gatekeeper, door — you designed a network on purpose. Now write it in compose."
exit 0
