## Situation

Your stack has grown: a frontend, an API, and a database that must never face the internet. Compose gives every service *one* flat network — fine for the tutorial, not for real design. You want walls where they matter.

## Your Task

Design a two-network topology by hand: public things and private things, with one container joining both.

## What You Already Know

From S3.4.1 — Stop Running as Root — you already know:

- `docker run --rm alpine:3.19 whoami`
- `docker build -t userapp:1.0 /tmp/s341`
- `docker exec userapp sh -c 'apk add curl'`


