## Situation

You need to run `docker system prune -a --volumes` (or `down -v`, or a volume rm) on a shared machine. One flag deletes *every* unused volume — including something important someone forgot to name. The command is legal; the question is whether *today* is the day it costs you a database.

## Your Task

Build and rehearse the pre-destroy ritual: inventory, backup, verify, then — and only then — destroy.

## What You Already Know

From S4.5.1 — Rescue Data From a Damaged Volume — you already know:

- `docker ps -a --filter volume=s451-data --format '{{.Names}}'`
- `docker run --rm -v s451-data:/data:ro alpine:3.19 ls -laR /data`
- `docker run --rm -v s451-data:/data:ro alpine:3.19 sh -c \`


