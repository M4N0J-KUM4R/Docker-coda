#!/bin/bash
# step4/verify.sh — version 1.1 was built and serves the new greeting.
set -e
if ! docker image inspect myapp:1.1 >/dev/null 2>&1; then
  echo "FAIL: The image myapp:1.1 does not exist." >&2
  echo "      Change the greeting in /tmp/s211-app/app.py and build with -t myapp:1.1 ." >&2
  exit 1
fi
BODY=$(curl -s http://localhost:5001 2>/dev/null || true)
echo "$BODY" | grep -q "version 1.1" || {
  echo "FAIL: The 1.1 container on port 5001 did not answer with the new greeting." >&2
  echo "      Run: docker run -d --name myapp11 -p 5001:5000 myapp:1.1" >&2
  exit 1
}
echo "PASS: Version 1.1 built, running and answering. You ship releases now."
exit 0
