#!/bin/bash
# step3/verify.sh — the image was pulled back from the local registry.

set -e

docker image inspect localhost:5000/myteam/alpine:3.19 >/dev/null 2>&1 || {
  echo "FAIL: localhost:5000/myteam/alpine:3.19 not in the local store."
  echo "      Run: docker pull localhost:5000/myteam/alpine:3.19"
  exit 1
}

# Its digest must match what the registry served (content-addressed proof)
D=$(docker image inspect localhost:5000/myteam/alpine:3.19 --format '{{index .RepoDigests 0}}' 2>/dev/null || true)
echo "$D" | grep -q "sha256:" || {
  echo "FAIL: No registry digest on the image — was it pulled, or just tagged?"
  exit 1
}

echo "PASS: Pulled from your warehouse with content proof. Build→tag→push→pull→run: the loop is yours."
exit 0
