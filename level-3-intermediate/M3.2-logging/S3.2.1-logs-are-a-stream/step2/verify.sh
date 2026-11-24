#!/bin/bash
# step2/verify.sh — the stream-habit container is logging to stdout.

set -e

S=$(docker inspect -f '{{.State.Running}}' logs-good2 2>/dev/null || true)
[ "$S" = "true" ] || { echo "FAIL: logs-good2 is not running. Re-run step 2 commands." >&2; exit 1; }

L=$(docker logs logs-good2 2>&1 | tail -1)
echo "$L" | grep -q "request handled" || {
  echo "FAIL: No log lines visible via docker logs."
  echo "      The app must echo to stdout: docker run -d --name logs-good2 alpine:3.19 sh -c 'while true; do echo ...; sleep 5; done'"
  exit 1
}

echo "PASS: Console is the log. Docker collects stdout — the stream habit."
exit 0
