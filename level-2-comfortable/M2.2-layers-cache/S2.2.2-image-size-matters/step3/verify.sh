#!/bin/bash
# step3/verify.sh — the Dockerfile cleans up within the same RUN layer.

set -e

if ! docker image inspect fat:3.0 >/dev/null 2>&1; then
  echo "FAIL: No image fat:3.0."
  echo "      Run: docker build -t fat:3.0 /tmp/s222"
  exit 1
fi

# The cleanup must live on the same RUN line (same layer) as the install
if ! grep -qE '^RUN .*(apk add --no-cache|apt-get install.*&& *rm -rf /var/lib/apt/lists)' /tmp/s222/Dockerfile; then
  echo "FAIL: The cleanup is not in the same RUN line as the install."
  echo "      Good:  RUN apk add --no-cache curl"
  echo "      Or:    RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*"
  exit 1
fi

echo "PASS: Cleanup happens in the same layer, so the junk never lands in the image."
exit 0
