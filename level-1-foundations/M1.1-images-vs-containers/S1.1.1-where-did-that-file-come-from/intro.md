## Situation

You just ran a container with `docker run alpine ls /`.
A list of files appeared. But wait — this machine never installed Alpine Linux.
Where did that `ls` command come from? Where did those files come from?

## Your Task

Look inside a Docker image. Find out that an image is just a **folder full of files**, packed and ready to run. Nothing magic.

By the end you will be able to answer this question yourself:

> "An image is a snapshot of files. A container is that snapshot, running."

## What You Already Know

From S0.4.1 — The Machine is Full of Junk, Clean It Up (Level 0 Capstone) — you already know:

- `docker ps -a`
- `docker images`
- `docker stop $(docker ps -q)`


