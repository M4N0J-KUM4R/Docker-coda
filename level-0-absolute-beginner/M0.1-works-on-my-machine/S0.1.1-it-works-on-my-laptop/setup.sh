#!/bin/bash
# setup.sh — Scenario S0.1.1 "It Works on My Laptop, Not on the Server"
# Idempotent: running it twice produces the same state.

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

SCENARIO_DIR="$(cd "$(dirname "$0")" && pwd)"
ASSETS_DIR="$SCENARIO_DIR/assets"

# Write the Python script (uses Python 3.10+ match statement)
cat > "$ASSETS_DIR/app.py" <<'PYEOF'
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

# Write the Dockerfile (uses python:3.11 image which supports match statement)
cat > "$ASSETS_DIR/Dockerfile" <<'DOCKEREOF'
FROM python:3.11-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
DOCKEREOF

# Pre-pull the image so step 2 doesn't hang on download during the lesson
docker pull python:3.11-slim >/dev/null 2>&1 || true

# Make sure no leftover container is running from a previous attempt
docker rm -f ravis-app 2>/dev/null || true

exit 0
