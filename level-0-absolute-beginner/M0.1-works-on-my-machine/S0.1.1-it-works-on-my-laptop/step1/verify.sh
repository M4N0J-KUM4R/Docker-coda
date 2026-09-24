#!/bin/bash
# step1/verify.sh — confirm the learner actually tried to run app.py directly.
# We check the END STATE: the marker file .step1-observed must exist (created by learner).
# This is a deliberate marker pattern: step1 is a "try and observe" step, not a "produce an artifact" step.
# The learner creates the marker file after observing the result.

set -e

# app.py must exist (provisioned by Killercoda via assets block)
if [ ! -f "/root/app.py" ]; then
  echo "FAIL: The file /root/app.py is missing."
  echo "      This file should have been auto-provisioned when the scenario started."
  echo "      Try refreshing the scenario, or re-run setup.sh."
  exit 1
fi

# The learner must create this marker file after observing the result
MARKER="/root/.step1-observed"
if [ ! -f "$MARKER" ]; then
  echo "FAIL: You haven't tried running 'python3 app.py' yet."
  echo "      Run the command: python3 app.py"
  echo "      Observe what happens (success or failure)."
  echo "      Then run: touch $MARKER"
  echo "      to confirm you've seen the result."
  exit 1
fi

echo "PASS: Good. You tried to run the script directly and saw what happened."
echo "      The failure you observed is exactly the problem Docker was invented to solve."
exit 0
