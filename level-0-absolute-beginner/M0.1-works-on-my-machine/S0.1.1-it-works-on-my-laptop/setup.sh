#!/bin/bash
# setup.sh — Scenario S0.1.1 "It Works on My Laptop, Not on the Server"
# Idempotent: running it twice produces the same state.
#
# This script runs in the learner's environment at /root/ (CWD). It creates
# the files the learner needs at startup so step text doesn't need heredocs.
# Per KILLERKODAPATTERNS.md Section 6: setup.sh CAN write files with absolute
# paths — this is the correct mechanism for static files we want to provision
# reliably.

set -e

# Check docker is available
if ! command -v docker >/dev/null 2>&1; then
  echo "FAIL: docker is not installed or not on PATH. Install Docker first." >&2
  exit 1
fi

# Check docker daemon is running
if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running. Start Docker Desktop or dockerd." >&2
  exit 1
fi

# Pre-pull the image so step 2 doesn't hang on download during the lesson
docker pull python:3.11-slim >/dev/null 2>&1 || true

# Make sure no leftover container is running from a previous attempt
docker rm -f ravis-app 2>/dev/null || true

# Provision Ravi's app.py to /root/ — this is the script that will FAIL on
# the host Python (too old to understand 'match' statement) but SUCCEED inside
# the Docker image (which uses Python 3.11).
cat > /root/app.py <<'PYEOF'
def handle_request(route):
    match route.split("/"):
        case [""]:
            return "Welcome to the home page."
        case ["users"]:
            return "Listing all users."
        case ["users", user_id]:
            return f"Showing user {user_id}."
        case _:
            return "404 Not Found."

if __name__ == "__main__":
    print("=== Ravi's App ===")
    print(handle_request(""))
    print(handle_request("users"))
    print(handle_request("users/42"))
    print(handle_request("unknown/path"))
PYEOF

# Provision the Dockerfile to /root/ — this is what the learner will build
# into the ravis-app image in step 2.
cat > /root/Dockerfile <<'DOCKEREOF'
FROM python:3.11-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
DOCKEREOF

# Files are now at /root/app.py and /root/Dockerfile. Step text just tells
# the learner what to run — no heredocs in markdown.

exit 0
