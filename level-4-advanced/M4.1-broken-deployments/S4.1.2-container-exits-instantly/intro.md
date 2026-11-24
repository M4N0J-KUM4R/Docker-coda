## Situation

The deploy says "done" — but `docker ps` shows nothing. The container starts and exits within a second, over and over. Nothing to logs, nothing to grab. This one has a special frustration: *the crime scene deletes itself*.

## Your Task

Catch an exiting container's last words using three evidence tricks, then fix each of the three classic causes.

## What You Already Know

From S4.1.1 — The Deployment Worked Yesterday and Fails Today — you already know:

- `docker image inspect shop-api:latest --format '{{.Id}}'`
- `docker tag busybox:latest shop-api:latest 2>/dev/null || docker pull -q busybox:latest && docker tag busybox:latest shop-api:latest`
- `docker image inspect shop-api:latest --format '{{.Created}} {{json .RepoDigests}}'`


