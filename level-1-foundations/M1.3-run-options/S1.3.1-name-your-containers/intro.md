## Situation

You run a few containers and suddenly `docker ps` shows names like `competent_nightingale` and `festive_turing`. Which one is your web app? Which is the database? Nobody knows.

## Your Task

Name your containers on purpose, and learn the flags that make `docker run` do what you actually meant.

## What You Already Know

From S1.2.2 — Pin the Image by Digest, Not by Tag — you already know:

- `docker search alpine`
- `docker image inspect alpine:3.19 --format '{{index .RepoDigests 0}}'`
- `docker run --rm alpine@sha256:YOUR_DIGEST_HERE cat /etc/os-release`


