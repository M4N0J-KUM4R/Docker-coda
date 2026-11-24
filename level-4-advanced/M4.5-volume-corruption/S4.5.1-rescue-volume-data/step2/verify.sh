#!/bin/bash
# step2/verify.sh — survivors copied to s451-rescue.

set -e

docker run --rm -v s451-rescue:/r:ro alpine:3.19 test -f /r/schema.version || {
  echo "FAIL: schema.version not in the rescue volume."
  echo "      Re-run the copy command from step 2."
  exit 1
}
docker run --rm -v s451-rescue:/r:ro alpine:3.19 grep -q "order 1002" /r/customers/order-1002.txt || {
  echo "FAIL: order-1002.txt did not survive the copy intact."
  exit 1
}

echo "PASS: Survivors secured in a separate volume. Damaged data cannot get worse."
exit 0
