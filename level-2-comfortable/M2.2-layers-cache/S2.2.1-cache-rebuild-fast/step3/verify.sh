#!/bin/bash
# step3/verify.sh — the fixed Dockerfile puts COPY requirements before COPY . .

set -e

D=/tmp/s221/Dockerfile
[ -f "$D" ] || { echo "FAIL: No Dockerfile in /tmp/s221." >&2; exit 1; }

if ! docker image inspect fast:1.0 >/dev/null 2>&1; then
  echo "FAIL: No image fast:1.0. Run: docker build -t fast:1.0 /tmp/s221"
  exit 1
fi

COPY_REQ=$(grep -n "COPY requirements" "$D" | head -1 | cut -d: -f1)
COPY_ALL=$(grep -n "COPY \. " "$D" | head -1 | cut -d: -f1)
if [ -z "$COPY_REQ" ] || [ -z "$COPY_ALL" ] || [ "$COPY_REQ" -gt "$COPY_ALL" ]; then
  echo "FAIL: The order is wrong. requirements.txt must be COPY'd (and installed) BEFORE the code:"
  echo "      COPY requirements.txt /app/"
  echo "      RUN pip install ..."
  echo "      COPY . /app"
  exit 1
fi

echo "PASS: Dependencies build first, code last. Code-only changes now rebuild in seconds."
exit 0
