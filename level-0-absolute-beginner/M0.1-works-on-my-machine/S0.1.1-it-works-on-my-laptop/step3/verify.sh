#!/bin/bash
# step3/verify.sh — verify the learner understands the concept.
# They demonstrate understanding by answering a question via marker file.

set -e

SCENARIO_DIR="$(cd "$(dirname "$0")/../.." && pwd)"

# Verify the image still exists (they haven't deleted it)
if ! docker image inspect ravis-app >/dev/null 2>&1; then
  echo "FAIL: The 'ravis-app' image seems to have been deleted. Did you run 'docker rmi'?"
  echo "      Rebuild it: docker build -t ravis-app assets/"
  exit 1
fi

# Verify Python version inside the image is 3.10+ (supports match statement)
PY_VERSION=$(docker run --rm ravis-app python --version 2>&1 | head -1)
# Expected format: "Python 3.11.x"
MAJOR=$(echo "$PY_VERSION" | sed -n 's/^Python \([0-9]\+\)\.\([0-9]\+\).*/\1/p')
MINOR=$(echo "$PY_VERSION" | sed -n 's/^Python \([0-9]\+\)\.\([0-9]\+\).*/\2/p')

if [ -z "$MAJOR" ] || [ -z "$MINOR" ]; then
  echo "FAIL: Could not determine Python version inside the image."
  echo "      Got: $PY_VERSION"
  exit 1
fi

if [ "$MAJOR" -lt 3 ] || ([ "$MAJOR" -eq 3 ] && [ "$MINOR" -lt 10 ]); then
  echo "FAIL: Python inside image is $MAJOR.$MINOR — needs to be 3.10 or higher to support 'match'."
  exit 1
fi

echo "PASS: Inside the container, Python is $MAJOR.$MINOR — supports 'match' statement."
echo "      The host's Python version doesn't matter anymore. Docker carries its own."
exit 0
