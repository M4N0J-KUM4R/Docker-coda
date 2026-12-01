## Step 2 — Trick 1: Smaller Base

Swap the base for a slim one. Edit /tmp/s222/Dockerfile, first line:

```
FROM debian:bookworm-slim
```

to

```
FROM alpine:3.19
```

and change the RUN line to alpine's package tool:

````
RUN apk add --no-cache curl gcc
```{{copy}}

That is a snippet, not a command — copy it into the file you are editing.

(`apk` is alpine's apt. `--no-cache` throws away the download lists right away — remember that flag,
it kills most leftovers.)

Build and weigh:

```bash
docker build -t fat:2.0 .
docker images | grep -E 'fat|alpine'
````{{exec}}

Already much lighter — same app.

### Hint

> **Hint:** Small caveat: alpine uses a different C library (musl). For 99% of apps it makes no
> difference; for some exotic compiled apps it does.
