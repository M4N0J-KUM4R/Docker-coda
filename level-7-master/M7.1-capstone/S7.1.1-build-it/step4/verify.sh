#!/bin/bash
# step4/verify.sh — health check and log limits are in place.
set -e
STATUS=$(docker inspect -f '{{.State.Health.Status}}' s711-web 2>/dev/null || echo missing)
[ "$STATUS" = "healthy" ] || { echo "FAIL: s711-web health status is '$STATUS', need healthy." >&2; exit 1; }
MAXSIZE=$(docker inspect -f '{{.HostConfig.LogConfig.Config}}' s711-web)
echo "$MAXSIZE" | grep -q max-size || { echo "FAIL: No log size limit configured." >&2; exit 1; }
echo "PASS: Observed (healthy) and bounded (log limits). Now secure it."
exit 0
