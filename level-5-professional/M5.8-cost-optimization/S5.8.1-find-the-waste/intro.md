## Situation

The cloud bill went up 40% this quarter. Nobody added anything. Storage is the suspect: old images, dead containers and forgotten volumes pile up quietly, and every gigabyte is billed.

## Your Task

1. Measure the waste: see what Docker is storing and what is actually used.
2. Find the three big hoarders: dead containers, dangling images, unused volumes.
3. Clean them safely and prove the space came back.

## What You Already Know

From S5.7.2 — Pin Your Image by Digest — you already know:

- `docker images --digests localhost:5000/s572-app`
- `docker run -d --name s572-app "$IMAGE"`


## The Big Idea

You cannot delete what you never measured. First look, then clean — and never clean blind.
