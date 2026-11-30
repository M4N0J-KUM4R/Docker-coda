## Situation

You just inherited a Docker host from a colleague who left the company last week. They were running
experiments — trying out different containers, building images, abandoning them halfway through. The
machine is a mess.

Your team lead says: "Clean it up. I want it as if Docker was just installed. But don't delete
anything we actually need — we still need `nginx:alpine` and `python:3.11-slim` as base images."

## Your Mission

1. Survey what's on the machine — running containers, stopped containers, images.
2. Stop all running containers that aren't part of this scenario.
3. Remove all stopped containers.
4. Remove all images EXCEPT `nginx:alpine` and `python:3.11-slim`.
5. Run `docker system prune` to clean up dangling resources.
6. Verify the machine is clean (only the two required images remain, no containers).

## What You Already Know

From S0.1, S0.2, S0.3, you know:

- `docker run`, `docker run -d`
- `docker ps`, `docker ps -a` (with filters and formats)
- `docker logs`
- `docker stop`, `docker rm`
- The difference between images (the photograph) and containers (the prints)

## What You Need to Figure Out

How do you remove images? How do you clean up "dangling" stuff that isn't a container or a tagged
image? How do you do all this without spending 20 minutes typing each name individually?

This is the capstone. I'll give you fewer hints than before. You should be able to figure most of
this out from what you already know, plus the `docker --help` output.
