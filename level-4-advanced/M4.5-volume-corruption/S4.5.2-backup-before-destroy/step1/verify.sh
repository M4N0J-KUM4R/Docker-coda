#!/bin/bash
# step1/verify.sh — the learner listed volumes and checked usage.

set -e

docker volume inspect s452-orders >/dev/null 2>&1 || {
  echo "FAIL: s452-orders is gone — before ANY prune-style command, inventory first!"
  echo "      Re-run scenario setup to restore the lab."
  exit 1
}

echo "PASS: Inventory done — 'unused' just means 'not mounted right now'. Prune sees no names, only orphans."
exit 0
