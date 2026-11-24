#!/bin/bash
# step3/verify.sh — typo fixed, service stays up.
set -e
if ! docker ps --filter name=s611-payments --filter status=running | grep -q s611-payments; then
  echo "FAIL: s611-payments is not running." >&2
  echo "      Fix the config typo and run the container again." >&2
  exit 1
fi
if ! grep -q '^PAYMENTS_RETRY=' /tmp/s611-app/config.env; then
  echo "FAIL: The config still has no PAYMENTS_RETRY line." >&2
  exit 1
fi
if ! docker logs s611-payments 2>/dev/null | grep -q "payments service up"; then
  echo "FAIL: The app did not report a clean start." >&2
  exit 1
fi
echo "PASS: Root cause fixed. The service survives past its old death point."
exit 0
