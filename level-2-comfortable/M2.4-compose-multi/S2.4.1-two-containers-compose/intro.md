## Situation

Your real app is not one container. It is a web app + a database + maybe a cache. Starting them one by one with long `docker run` commands, in the right order, with the right flags — nobody wants to type that.

## Your Task

Describe the whole app in one small file, `compose.yaml`, and bring it up and down with one command each.

## What You Already Know

From S2.3.1 — One Image, Every Environment — you already know:

- `docker build -t env-app:1.0 .`
- `docker run --rm -e APP_MODE=production -e APP_GREETING="hello customer" env-app:1.0`
- `docker run --rm --env-file /tmp/s231/env.list env-app:1.0`


