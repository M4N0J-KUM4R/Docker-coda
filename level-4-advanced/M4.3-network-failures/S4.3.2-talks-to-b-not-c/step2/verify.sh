#!/bin/bash
# step2/verify.sh — the network map is readable: A,B on net-x; C on net-y.

set -e

X=$(docker network inspect net-x --format '{{range .Containers}}{{.Name}} {{end}}' 2>/dev/null || true)
Y=$(docker network inspect net-y --format '{{range .Containers}}{{.Name}} {{end}}' 2>/dev/null || true)

echo "$X" | grep -q ct-a && echo "$X" | grep -q ct-b || {
  echo "FAIL: net-x does not hold A and B. Fixture changed."; exit 1; }
echo "$Y" | grep -q ct-c || {
  echo "FAIL: net-y does not hold C. Fixture changed."; exit 1; }

echo "PASS: Map read — the asymmetry is a design fact, not a fault. Now decide the fix."
exit 0
