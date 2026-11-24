## Situation

Friday's deploy worked. Monday's deploy — same command, same file — broke the shop. Everyone swears "nothing changed". Something changed: the *image behind the tag*.

## Your Task

Reproduce this classic incident, catch the drift with evidence, and pin it shut forever.

## What You Already Know

From S3.8.1 — Run Your Own Private Registry — you already know:

- `docker inspect registry --format '{{json .Mounts}}'`
- `docker tag alpine:3.19 localhost:5000/myteam/alpine:3.19`
- `docker rmi localhost:5000/myteam/alpine:3.19`


