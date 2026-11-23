#!/bin/bash
# step3/verify.sh — docker volume command works (understanding step).

set -e

docker volume ls >/dev/null 2>&1 || { echo "FAIL: docker volume is not available." >&2; exit 1; }

echo "PASS: You can name the three storage places — and you know why the container layer is the wrong one."
exit 0
