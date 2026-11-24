#!/bin/bash
# step1/verify.sh — the writable container has the attacker's file.
set -e
if ! docker exec s532-rw cat /etc/important-file 2>/dev/null | grep -q "attacker-was-here"; then
  echo "FAIL: The file /etc/important-file is not in s532-rw."
  echo "      Run the three commands from step 1."
  exit 1
fi
echo "PASS: A normal container lets anyone write anywhere. Now let's stop that."
exit 0
