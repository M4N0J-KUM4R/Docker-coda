## Situation

An app in a container is "acting weird". From your machine you cannot see anything — but the answer is inside the container. You need a way in.

## Your Task

Open a shell inside a *running* container, look around, and find the evidence. This is the single most used debugging skill in Docker.

## What You Already Know

From S1.3.2 — Pass Configuration Without Rebuilding the Image — you already know:

- `docker run --rm alpine:3.19 env`
- `docker run --rm -e GREETING="hello from dev" alpine:3.19 env`
- `docker run --rm -e NAME=Sam alpine:3.19 sh -c 'echo "Hello, $NAME!"'`


