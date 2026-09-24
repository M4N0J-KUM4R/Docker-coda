#!/bin/bash
# step1/verify.sh — confirm the learner created app.py and tried to run it.
# End state checked: /root/app.py exists, /root/.step1-observed marker exists.

set -e

# 1. app.py must exist (learner should have created it via the {{exec}} heredoc)
if [ ! -f "/root/app.py" ]; then
  echo "FAIL: The file /root/app.py is missing."
  echo "      Click the first {{exec}} button in step 1 to create app.py."
  exit 1
fi

# 2. app.py must contain the expected Python code (uses match statement)
if ! grep -q "def handle_request" /root/app.py; then
  echo "FAIL: /root/app.py exists but doesn't look like Ravi's script."
  echo "      Make sure you clicked the {{exec}} button that creates app.py with the heredoc."
  exit 1
fi

# 3. The learner must have created the marker file after observing the result
MARKER="/root/.step1-observed"
if [ ! -f "$MARKER" ]; then
  echo "FAIL: You haven't tried running 'python3 app.py' yet."
  echo "      Click the {{exec}} button that runs: python3 app.py"
  echo "      Observe what happens (success or failure)."
  echo "      Then click the {{exec}} button that runs: touch $MARKER"
  exit 1
fi

echo "PASS: Good. You created app.py and tried to run it directly."
echo "      The failure you observed is exactly the problem Docker was invented to solve."
exit 0
