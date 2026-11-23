## Situation

You pinned `alpine:3.19`. Safe? Almost. A tag is still a *pointer* someone can move — even a version tag can be re-pushed by mistake. Companies that must be 100% sure pin by **digest**: an unchangeable fingerprint of the exact files.

## Your Task

Learn where images live (registries), then pin an image by its digest — the strongest pin Docker offers.
