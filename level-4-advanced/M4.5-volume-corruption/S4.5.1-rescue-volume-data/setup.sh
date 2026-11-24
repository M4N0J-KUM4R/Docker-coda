#!/bin/bash
# setup.sh — Scenario S4.5.1 "Rescue Data From a Damaged Volume"
# Idempotent. Creates a volume with good + garbage files.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

docker pull alpine:3.19 >/dev/null 2>&1 || true
docker volume rm s451-data >/dev/null 2>&1 || true
docker volume create s451-data >/dev/null
docker rm -f rescue-src 2>/dev/null || true

# "Yesterday's" good data
docker run --rm -v s451-data:/data alpine:3.19 sh -c '
  mkdir -p /data/customers
  echo "order 1001, $49"  > /data/customers/order-1001.txt
  echo "order 1002, $12"  > /data/customers/order-1002.txt
  echo "schema v7"        > /data/schema.version
'
# The damage: a deploy script wrote logs and garbage over the volume
docker run --rm -v s451-data:/data alpine:3.19 sh -c '
  echo "deploy log garbage 1" > /data/deploy.log
  dd if=/dev/urandom of=/data/customers/order-1001.txt bs=1c count=40 2>/dev/null
'
echo "fixture ready: good data + garbage in s451-data"
