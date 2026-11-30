## Situation

You've run several containers by now — `hello-world`, `nginx` in foreground, `nginx` in background.
Some of them are still around. Some have been removed. You've lost track.

This is a normal situation. Real engineers have dozens of containers running and stopped on their
machines. The first thing you do when you sit down at a Docker host is ask: "What's here?"

## Your Mission

1. Use `docker ps` to see what's running right now.
2. Use `docker ps -a` to see all containers — including stopped ones.
3. Use `docker ps` with filters to narrow down what you're looking for.
4. Get comfortable enough with `docker ps` that it becomes muscle memory.

## What You Already Know

From S0.2.1 and S0.2.2, you know:

- `docker run` creates a container from an image
- `docker run -d` runs in the background
- `docker ps` lists running containers
- `docker ps -a` lists all containers, including stopped ones
- `docker stop`, `docker rm` clean up

## What You Need to Figure Out

How do you actually read the `docker ps` output? What do all those columns mean? How do you find the
one container you care about when there are ten on the machine?
