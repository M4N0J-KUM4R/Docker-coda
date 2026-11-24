## Situation

You pinned `alpine:3.19`. Safe? Almost. A tag is still a *pointer* someone can move — even a version tag can be re-pushed by mistake. Companies that must be 100% sure pin by **digest**: an unchangeable fingerprint of the exact files.

## Your Task

Learn where images live (registries), then pin an image by its digest — the strongest pin Docker offers.

## What You Already Know

From S1.2.1 — Why Did `docker pull nginx` Pull a Different Image Than Last Month? — you already know:

- `docker images`
- `docker pull alpine`
- `docker image inspect alpine:latest --format '{{.Id}}'`


