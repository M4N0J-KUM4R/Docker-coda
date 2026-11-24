#!/bin/bash
# step1/verify.sh — the port conflict is resolved (no service claims 8085).

set -e

grep -q "8085:80" /tmp/s461/compose.yaml && {
  echo "FAIL: compose.yaml still claims host port 8085 — already taken."
  echo "      Change the host side (e.g. 8086:80). You may not kill the squatter."
  exit 1
}

echo "PASS: Port conflict resolved the polite way — your side moved, the squatter lives."
exit 0
