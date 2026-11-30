# Level 0 — Absolute Beginner

This is where every learner starts. Zero Docker knowledge required.

## What you will learn

By the end of Level 0, you should be able to:

- Explain why Docker exists (the "works on my machine" problem)
- Run a container (both foreground and detached)
- Pull images from Docker Hub
- Use `docker ps` and `docker ps -a` with filters and formats
- Read container logs (past and live)
- Stop, remove, and clean up containers and images
- Use `docker system prune` for deep cleanup

## Scenarios

| ID     | Scenario                                 | Time   | Description                                                                                                                                         |
| ------ | ---------------------------------------- | ------ | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| S0.1.1 | It Works on My Laptop, Not on the Server | 15 min | Feel the pain Docker solves. Try to run a script that works on your teammate's machine, watch it fail. Then run it inside Docker and watch it work. |
| S0.2.1 | Run Hello World                          | 5 min  | Your first pre-built container. Pull and run `hello-world` from Docker Hub.                                                                         |
| S0.2.2 | Run a Container in the Background        | 10 min | Long-running services don't exit. Learn the `-d` flag and how to check on a detached container.                                                     |
| S0.3.1 | What's Running on This Machine?          | 10 min | Master `docker ps` and `docker ps -a`. Filter, format, and find what you need.                                                                      |
| S0.3.2 | What Did That Container Just Do? (logs)  | 10 min | Read container logs, follow them live, and limit output.                                                                                            |
| S0.4.1 | The Machine is Full of Junk, Clean It Up | 15 min | Level 0 capstone. Inherit a messy Docker host, survey the mess, clean it up systematically.                                                         |

## How to use these scenarios

Each scenario is a KillerKoda-compatible directory with:

- `intro.md` — Read this first. It sets up the situation.
- `step1/`, `step2/`, ... — Each step has a `text.md` (the task) and a `verify.sh` (the automated
  check).
- `finish.md` — Read this after all steps pass. It explains what happened, why it matters, and gives
  you a challenge.
- `setup.sh` — Run this before starting. It provisions the environment.

## Prerequisites

- Docker installed and running (Docker Desktop or Docker Engine)
- A terminal
- Willingness to try things and observe what happens

## After Level 0

Move on to `../level-1-foundations/`. Level 1 goes deeper into images and containers, tags and
registries, port mapping, volumes, and the difference between `docker run` and `docker exec`.
