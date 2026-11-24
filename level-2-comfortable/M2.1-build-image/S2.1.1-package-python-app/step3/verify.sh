#!/bin/bash
# step3/verify.sh — the app container ran and answered; then cleaned up.

set -e

# Re-run the check end-to-end to prove the image really works
docker rm -f myapp-verify >/dev/null 2>&1 || true
docker run -d --name myapp-verify -p 5001:5000 myapp:1.0 >/dev/null 2>&1 || {
  echo "FAIL: Could not run a container from myapp:1.0."
  echo "      Was the image built with CMD [\"python\", \"app.py\"]?"
  exit 1
}

sleep 2
BODY=$(curl -s --max-time 5 http://localhost:5001/ || true)
docker rm -f myapp-verify >/dev/null 2>&1 || true

if ! echo "$BODY" | grep -q "Hello from my own image"; then
  echo "FAIL: The app did not answer on port 5000."
  echo "      Check the CMD line and that app.py listens on 0.0.0.0."
  exit 1
fi

echo "PASS: Your image runs anywhere with one command. That is the whole point of Docker."
exit 0
