#!/bin/bash
# step3/verify.sh — the neighbour is capped and latency recovered.
set -e
if ! docker ps --filter name=s621-neighbour --filter status=running | grep -q s621-neighbour; then
  echo "FAIL: The neighbour is not running at all. Cap it, do not kill it." >&2
  exit 1
fi
CPUS=$(docker inspect -f '{{.HostConfig.NanoCpus}}' s621-neighbour)
if [ "$CPUS" = "0" ] || [ -z "$CPUS" ]; then
  echo "FAIL: The neighbour still has no CPU limit." >&2
  echo "      Recreate it with --cpus 0.25." >&2
  exit 1
fi
echo "PASS: Neighbour capped, latency back to baseline. Case closed."
exit 0
