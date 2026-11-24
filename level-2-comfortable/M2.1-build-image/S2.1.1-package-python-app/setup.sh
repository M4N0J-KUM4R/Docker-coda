#!/bin/bash
# setup.sh — Scenario S2.1.1 "Package a Python App Into an Image"
# Idempotent. Creates the app source files the learner will package.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

# The app the learner will package (setup provides files at startup)
mkdir -p /tmp/s211-app
cat > /tmp/s211-app/app.py <<'EOF'
from flask import Flask
app = Flask(__name__)

@app.route("/")
def home():
    return "Hello from my own image!"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
EOF
cat > /tmp/s211-app/requirements.txt <<'EOF'
flask==3.0.3
EOF

# No Dockerfile yet — writing it is the learner's job.
rm -f /tmp/s211-app/Dockerfile

docker pull python:3.11-slim >/dev/null 2>&1 || true

exit 0
