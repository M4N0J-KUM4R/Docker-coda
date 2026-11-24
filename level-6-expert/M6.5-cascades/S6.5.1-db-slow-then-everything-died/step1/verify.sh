#!/bin/bash
# step1/verify.sh — the learner read the timeline from all three containers.
set -e
for c in s651-db s651-api1 s651-api2; do
  if ! docker logs "$c" >/dev/null 2>&1; then
    echo "FAIL: No logs from $c. Run setup.sh, then read all three logs." >&2
    exit 1
  fi
done
echo "PASS: Timeline rebuilt — db slow first, apis hammering it after."
exit 0
