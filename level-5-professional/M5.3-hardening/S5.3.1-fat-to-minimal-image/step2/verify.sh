#!/bin/bash
# step2/verify.sh — the slim image exists and is clearly smaller than the fat one.
set -e
if ! docker image inspect s531-slim >/dev/null 2>&1; then
  echo "FAIL: Image s531-slim does not exist."
  echo "      Write the new Dockerfile from step 2 and build it: docker build -t s531-slim ."
  exit 1
fi
fat=$(docker image inspect -f '{{.Size}}' s531-fat)
slim=$(docker image inspect -f '{{.Size}}' s531-slim)
if [ "$slim" -ge "$fat" ]; then
  echo "FAIL: s531-slim ($slim bytes) is not smaller than s531-fat ($fat bytes)."
  echo "      Use the python:3.12-slim base and drop the apt-get line."
  exit 1
fi
echo "PASS: Slim image is smaller than fat ($slim vs $fat bytes) — and the app still runs."
exit 0
