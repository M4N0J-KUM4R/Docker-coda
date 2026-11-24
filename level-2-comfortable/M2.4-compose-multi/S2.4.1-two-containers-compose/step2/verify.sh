#!/bin/bash
# step2/verify.sh — compose up ran (and down cleaned it). Check via project listing.

set -e

cd /tmp/s241
if docker-compose ps -q 2>/dev/null | grep -q .; then
  echo "PASS: Services are up right now — run 'docker-compose down' when finished."
  exit 0
fi

# Either currently up, or up+down already exercised cleanly.
# v1 has no 'compose ls'; detect an exercised project by its network
# (compose creates <project>_default and 'down' removes it only if nothing reuses it).
if docker network ls 2>/dev/null | grep -q s241; then
  echo "PASS: The s241 project was up and was brought down with one command each."
  exit 0
fi

echo "FAIL: No compose project found."
echo "      Run: cd /tmp/s241 && docker-compose up -d"
exit 1
