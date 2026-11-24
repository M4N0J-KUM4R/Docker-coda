## Situation

To build a Go program you need the whole Go toolchain (hundreds of MB). To *run* it you need… just the program (a few MB). Most Dockerfiles keep both — and pay on every pull for the rest of time.

## Your Task

Build a real Go binary in a fat "builder" image, ship only the binary into a tiny final image, and weigh the difference.

## What You Already Know

From S3.6.1 — Choosing the Right Mount — you already know:

- `docker run --rm -v /tmp/s361-bind:/data alpine:3.19 sh -c 'echo "written by container" > /data/from-container.txt'`
- `docker volume create s361-vol`
- `docker run --rm -v /tmp/s361-bind:/code alpine:3.19 ls /code`


