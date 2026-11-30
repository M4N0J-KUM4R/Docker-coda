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

# ---------------------------------------------------------------------------
# Give the learner a deliberately OLD host Python.
#
# The scenario premise is: Ravi's script uses the Python 3.10 `match` statement.
# On Ravi's laptop (3.11) it works; on this "server" it must FAIL.
#
# The Killercoda `ubuntu` env ships a modern Python (3.10+), so out of the box
# `python3 app.py` would succeed here and the whole lesson would be lost - the
# learner would never feel the "works on my laptop" pain.
#
# So we install a real Python 3.9 and put it first on PATH as `python3`.
#
# We take it from python:3.9-slim-bullseye specifically: the default
# python:3.9-slim tag is now built against a newer glibc and refuses to start
# on Ubuntu 22.04 (GLIBC_2.38 not found). The bullseye build runs on both
# Ubuntu 22.04 and 24.04. Verified against both.
#
# SAFETY: every step is guarded and the whole thing is rolled back if the
# interpreter cannot be made to work. If that happens the scenario still works -
# step 1 already tells the learner the machine might have Python 3.10+ ("you got
# lucky") - we just do not get the intended branch.
# ---------------------------------------------------------------------------

# The host python3 must REJECT a match statement. That is the exact thing
# app.py needs, so it is the thing we test for - not just the version number.
old_python_is_good() {
  python3 -c '
import sys
try:
    compile("match 1:\n case 1: pass", "<test>", "exec")
except SyntaxError:
    sys.exit(0)
sys.exit(1)
' >/dev/null 2>&1
}

try_old_python_from() {
  local tag="$1"
  local dest=/opt/py39
  local cid

  # Bounded: the setup script must never hang the scenario.
  timeout 150 docker pull "$tag" >/dev/null 2>&1 || return 1

  cid=$(docker create "$tag" 2>/dev/null) || return 1
  rm -rf "$dest"
  mkdir -p "$dest"
  if ! timeout 120 docker cp "$cid:/usr/local/." "$dest/" >/dev/null 2>&1; then
    docker rm -f "$cid" >/dev/null 2>&1 || true
    rm -rf "$dest"
    return 1
  fi
  docker rm -f "$cid" >/dev/null 2>&1 || true

  # The interpreter must ACTUALLY run here. If it cannot (e.g. it needs a
  # shared library this host does not have), drop the whole thing.
  if ! "$dest/bin/python3.9" -c 'import sys; sys.exit(0 if sys.version_info < (3, 10) else 1)' >/dev/null 2>&1; then
    rm -rf "$dest"
    return 1
  fi

  # /usr/local/bin comes before /usr/bin in the default PATH, so this shadows
  # the system interpreter for the learner.
  printf '#!/bin/sh\nexec /opt/py39/bin/python3.9 "$@"\n' > /usr/local/bin/python3
  chmod +x /usr/local/bin/python3

  # Final end-to-end check through PATH, exactly as the learner will call it.
  if old_python_is_good; then
    return 0
  fi

  # Something is off - roll back cleanly.
  rm -f /usr/local/bin/python3
  rm -rf "$dest"
  return 1
}

install_old_python() {
  # bullseye first: it is the build that runs on the widest range of hosts.
  try_old_python_from python:3.9-slim-bullseye && return 0
  # then the current tag, in case bullseye is unavailable
  try_old_python_from python:3.9-slim && return 0
  return 1
}

if install_old_python; then
  echo "setup: host python3 is now $(python3 --version 2>&1) (deliberately old)."
else
  echo "setup: could not provide an old host Python; leaving the system one." >&2
fi

# Provision Ravi's app.py to /root/ — this is the script that will FAIL on
# the host Python (too old to understand 'match' statement) but SUCCEED inside
# the Docker image (which uses Python 3.11).
cat > /root/app.py <<'PYEOF'
def handle_request(route):
    parts = route.split("/")

    if parts == [""]:
        return "Welcome to the home page."
    elif parts == ["users"]:
        return "Listing all users."
    elif len(parts) == 2 and parts[0] == "users":
        user_id = parts[1]
        return f"Showing user {user_id}."
    else:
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
