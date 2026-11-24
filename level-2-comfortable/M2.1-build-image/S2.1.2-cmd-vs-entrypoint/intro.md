## Situation

You built `myapp` with `CMD`. Then you notice some images act differently: `docker run image arg` *replaces* the command in some images, and *adds to it* in others. The reason is the difference between `CMD` and `ENTRYPOINT`.

## Your Task

Build the same app both ways and see the difference with your own eyes.

## What You Already Know

From S2.1.1 — Package a Python App Into an Image — you already know:

- `docker build -t myapp:1.0 .`
- `docker images myapp`
- `docker run -d --name myapp -p 5000:5000 myapp:1.0`


