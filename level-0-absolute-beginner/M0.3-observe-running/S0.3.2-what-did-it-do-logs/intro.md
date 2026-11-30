## Situation

You ran `nginx` in the background with `-d`. It's been running for ten minutes. Has it served any
requests? Has it crashed? Is it logging anything? You have no idea — the container is detached, its
output went somewhere you can't see.

This is the second-most-common question after "what's running?" — and the answer is `docker logs`.

## Your Mission

1. Read the logs of a running container.
2. Follow the logs in real time as the container writes new lines.
3. Limit the output to recent lines only (useful when logs are huge).
4. Read the logs of a stopped container (yes, you can still do that).

## What You Already Know

From S0.3.1, you know:

- `docker ps` lists running containers
- `docker ps -a` lists all containers including stopped
- Filters and formats help narrow down

## What You Need to Figure Out

When a container is detached, where does its output go? How do you read it later? How do you watch
it live?
