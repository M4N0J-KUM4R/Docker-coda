#!/bin/bash
# setup.sh — Scenario S0.1.1 "It Works on My Laptop, Not on the Server"
# Idempotent: running it twice produces the same scenario files and image.
# KillerKoda runs this as intro.background in the learner's environment.

set -e

# Provision the files before any Docker checks or image downloads. The setup
# runs in the background, so this minimizes the chance a learner reaches the
# first step while app.py is still missing.
mkdir -p /root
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

cat > /root/Dockerfile <<'DOCKEREOF'
FROM python:3.11-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
DOCKEREOF

# Docker is required for the build-and-run steps, but not for provisioning the
# host-side lesson files above.
if ! command -v docker >/dev/null 2>&1; then
  echo "FAIL: docker is not installed or not on PATH." >&2
  exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

# Remove only this scenario's leftover container, then pre-pull the base image
# so the build step is quick. Both operations happen after the lesson files
# have been created.
docker rm -f ravis-app 2>/dev/null || true
docker pull python:3.11-slim >/dev/null 2>&1 || true

exit 0
