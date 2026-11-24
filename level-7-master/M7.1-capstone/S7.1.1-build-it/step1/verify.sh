#!/bin/bash
# step1/verify.sh — a real plan exists (covers image, network, volume, health, port).
set -e
[ -f /tmp/s711-app/PLAN.md ] || {
  echo "FAIL: /tmp/s711-app/PLAN.md does not exist. Write the plan first." >&2
  exit 1
}
HITS=0
for w in image network volume health port; do
  grep -qi "$w" /tmp/s711-app/PLAN.md && HITS=$((HITS+1))
done
if [ "$HITS" -lt 4 ]; then
  echo "FAIL: The plan covers $HITS of 5 key topics (image, network, volume, health, port)." >&2
  echo "      Answer all five questions from step 1 in PLAN.md." >&2
  exit 1
fi
echo "PASS: The plan exists and covers the key decisions. Now build it."
exit 0
