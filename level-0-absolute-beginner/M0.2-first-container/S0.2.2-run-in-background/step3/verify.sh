#!/bin/bash
# step3/verify.sh — verify the learner checked running containers, then stopped and removed the background one.
# End state: container my-nginx-background is GONE (proves they removed it).

set -e

# 1. The container must be gone (the learner stopped and removed it)
if docker ps -a --format '{{.Names}}' | grep -q '^my-nginx-background$'; then
  echo "FAIL: Container 'my-nginx-background' still exists."
  echo "      Stop and remove it:"
  echo "      docker stop my-nginx-background"
  echo "      docker rm my-nginx-background"
  exit 1
fi

# 2. The nginx:alpine image must still be on the machine (proves they didn't delete the image)
if ! docker image inspect nginx:alpine >/dev/null 2>&1; then
  echo "FAIL: The 'nginx:alpine' image is gone. Did you run 'docker rmi'?"
  echo "      Re-pull it: docker pull nginx:alpine"
  exit 1
fi

echo "PASS: Container 'my-nginx-background' was stopped and removed."
echo "      Image 'nginx:alpine' is still on the machine — you can reuse it without pulling."
exit 0
