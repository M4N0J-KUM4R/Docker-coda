## Situation

You just saw how Docker solved the works-on-my-machine problem by packaging Python with the script.
That package was built locally, from a Dockerfile.

But here's a question: where did `python:3.11-slim` come from? You didn't build that. It just
appeared when you ran `docker build`.

The answer is: it came from Docker Hub, a public registry where people publish ready-made images.
There are images for Python, Node, nginx, Redis, PostgreSQL, Ubuntu, Alpine, and thousands more.
Anyone can pull them and use them.

In this scenario, you'll run a tiny pre-built image called `hello-world`. It's the simplest possible
Docker image — it just prints a welcome message and exits.

## Your Mission

Run your first pre-built container, from an image you didn't build yourself. Watch what happens when
Docker doesn't have the image locally.

## What You Already Know

From S0.1.1, you know:

- Docker packages apps with their dependencies into images
- `docker build` creates an image from a Dockerfile
- `docker run` starts a container from an image

## What You Need to Figure Out

What happens when you `docker run` an image that doesn't exist on your machine yet? Where does
Docker get it from?
