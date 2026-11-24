#!/bin/bash
# step1/verify.sh — the hog is present and uncaged.

set -e

CPU=$(docker inspect hog --format '{{.HostConfig.NanoCpus}}' 2>/dev/null || true)
[ -n "$CPU" ] || { echo "FAIL: hog missing. Re-run setup." >&2; exit 1; }

[ "$CPU" = "0" ] || {
  echo "FAIL: hog is already caged ($CPU nanocpus). Re-run setup for the incident state."
  exit 1
}

echo "PASS: Theft observed — one uncaged container owns a core; victims queue behind it."
exit 0
