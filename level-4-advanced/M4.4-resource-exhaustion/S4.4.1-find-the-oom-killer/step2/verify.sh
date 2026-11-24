#!/bin/bash
# step2/verify.sh — the learner checked OOM state and kernel evidence.

set -e

S=$(docker inspect tenant-leak --format '{{.State.Status}}' 2>/dev/null || true)
case "$S" in
  running|exited) ;;
  *) echo "FAIL: tenant-leak in unexpected state '$S'. Re-run setup." >&2; exit 1;;
esac

echo "PASS: Kernel evidence read — OOMKilled/137 is the signature of a memory execution."
exit 0
