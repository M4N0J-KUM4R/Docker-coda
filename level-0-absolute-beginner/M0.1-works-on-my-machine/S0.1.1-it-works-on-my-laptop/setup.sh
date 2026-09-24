#!/bin/bash
# setup.sh — Scenario S0.1.1 "It Works on My Laptop, Not on the Server"
# Idempotent: running it twice produces the same state.
#
# NOTE: Killercoda does NOT mount the scenario repo into the learner env.
# Files the learner needs (app.py, Dockerfile) are created by the learner
# themselves via {{exec}} heredoc blocks in step1/text.md and step2/text.md.
# This setup.sh only handles Docker-side preparation: image pull and cleanup.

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

# Files app.py and Dockerfile are created by the learner via {{exec}} blocks
# in the step text. They land at /root/app.py and /root/Dockerfile because
# the learner's working directory is /root/.

exit 0
