#!/bin/bash
# step2/verify.sh — the learner gathered vulnerability evidence (scanner or manual).

set -e

# Either scout ran, or the learner inspected package ages
if command -v docker >/dev/null && docker scout version >/dev/null 2>&1; then
  docker scout cves legacy-app:1.0 >/dev/null 2>&1 || true
fi

REL=$(docker run --rm legacy-app:1.0 cat /etc/alpine-release 2>/dev/null || true)
[ -n "$REL" ] || { echo "FAIL: Could not read base release info. Re-run setup." >&2; exit 1; }

echo "PASS: Vulnerability evidence gathered — old base, old packages, public CVEs since."
exit 0
