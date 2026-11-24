## Situation

Time to put Level 2 together. A real product is: an app container that stores data in a database container, with the data safe in a volume, the whole thing described in one file, one command to start.

## Your Task

Build the full stack — web app + postgres + volume — in compose, and prove the data survives a full teardown.

## What You Already Know

From S2.5.1 — The App Reaches the Database by Name — you already know:

- `docker network ls`
- `docker run --rm --network s251net alpine:3.19 ping -c2 s251-web`
- `docker run --rm --network s251net alpine:3.19 nslookup s251-web`


