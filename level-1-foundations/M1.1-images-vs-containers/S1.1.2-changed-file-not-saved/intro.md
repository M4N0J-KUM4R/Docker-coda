## Situation

You start a container, write an important file inside it, the container stops — and the file is gone. Poof.

This is not a bug. It is how containers are designed. Today you will *see* it happen, understand why, and never lose data to it again.

## Your Task

Prove with your own eyes that changes inside a container die with the container.

## What You Already Know

From S1.1.1 — Where Did That File Come From? — you already know:

- `docker run alpine:3.19 ls /`
- `docker images`
- `docker run alpine:3.19 cat /etc/os-release`


