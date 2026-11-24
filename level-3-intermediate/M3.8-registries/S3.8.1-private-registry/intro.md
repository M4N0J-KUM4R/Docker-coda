## Situation

Your team's images are on Docker Hub — public, or licensed seats, and every deploy reaches across the internet. Big shops run their own **registry**: a private image warehouse a firewall away, that CI pushes to and servers pull from.

## Your Task

Run a real private registry container, push an image to it, pull from it — the full journey, all on one machine.

## What You Already Know

From S3.7.1 — Multi-Stage: Small Final Image — you already know:

- `docker build -t gofat:1.0 .`
- `docker build -t gotiny:1.0 .`
- `docker run -d --name tiny-go -p 18083:8080 gotiny:1.0`


