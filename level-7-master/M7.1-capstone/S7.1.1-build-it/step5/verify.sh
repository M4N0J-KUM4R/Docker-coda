#!/bin/bash
# step5/verify.sh — read-only container, still healthy.
set -e
RO=$(docker inspect -f '{{.HostConfig.ReadonlyRootfs}}' s711-web 2>/dev/null || echo missing)
[ "$RO" = "true" ] || { echo "FAIL: The container is not read-only. Recreate with --read-only." >&2; exit 1; }
STATUS=$(docker inspect -f '{{.State.Health.Status}}' s711-web)
[ "$STATUS" = "healthy" ] || { echo "FAIL: The app is not healthy after locking down (status $STATUS). Fix the tmpfs paths." >&2; exit 1; }
curl -s localhost:8081 | grep -qi shop || { echo "FAIL: The site does not answer on port 8081." >&2; exit 1; }
echo "PASS: Locked down and still serving. Secure is a property you verify, not hope for."
exit 0
