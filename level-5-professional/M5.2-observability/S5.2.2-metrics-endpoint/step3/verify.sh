#!/bin/bash
# step3/verify.sh — a scrape history file holds several timestamped snapshots.
set -e
f=/tmp/s522-snapshots.log
if [ ! -s "$f" ]; then
  echo "FAIL: $f is missing or empty."
  echo "      Run the scrape loop from step 3."
  exit 1
fi
n=$(grep -c "orders_total" "$f" || true)
if [ "$n" -lt 2 ]; then
  echo "FAIL: $f holds fewer than 2 snapshots (found $n)."
  echo "      The loop must run at least twice, with a sleep between reads."
  exit 1
fi
echo "PASS: You scraped the page $n times into a history file. That is monitoring in miniature."
exit 0
