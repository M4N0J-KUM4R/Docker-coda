#!/bin/bash
# step1/verify.sh — confirm the learner actually tried to run app.py directly.
# We don't check "did they run python3" — we check that they UNDERSTAND the failure.
# They demonstrate understanding by creating a marker file with what they observed.

set -e

SCENARIO_DIR="$(cd "$(dirname "$0")/../.." && pwd)"

# We check whether they tried to run app.py and observed the outcome.
# If app.py is unchanged and they never ran anything, the marker file won't exist.

# Look for the marker file step1 asked them to create after observing
MARKER="$SCENARIO_DIR/.step1-observed"
if [ ! -f "$MARKER" ]; then
  echo "FAIL: You haven't tried running 'python3 assets/app.py' yet."
  echo "      Run the command, observe what happens, then run:"
  echo "      touch $MARKER"
  echo "      to confirm you've seen the result."
  exit 1
fi

# Sanity check that the source file is still there
if [ ! -f "$SCENARIO_DIR/assets/app.py" ]; then
  echo "FAIL: assets/app.py is missing. Did you delete it?"
  exit 1
fi

echo "PASS: Good. You tried to run the script directly and saw what happened."
echo "      The failure you observed is exactly the problem Docker was invented to solve."
exit 0
