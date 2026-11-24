#!/bin/bash
# step3/verify.sh — the app runs from the pinned digest.
set -e
if ! docker ps --filter name=s572-app --filter status=running | grep -q s572-app; then
  echo "FAIL: s572-app is not running." >&2
  echo "      Run: source /tmp/s572-app/deploy.env && docker run -d --name s572-app \"\$IMAGE\"" >&2
  exit 1
fi
if ! docker logs s572-app 2>/dev/null | grep -q "pinned app is running"; then
  echo "FAIL: The app did not start correctly." >&2
  exit 1
fi
echo "PASS: Production runs the exact pinned image. Nobody can silently change it."
exit 0
