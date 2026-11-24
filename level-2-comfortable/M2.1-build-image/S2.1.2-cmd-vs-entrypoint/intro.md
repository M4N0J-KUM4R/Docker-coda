## Situation

You built `myapp` with `CMD`. Then you notice some images act differently: `docker run image arg` *replaces* the command in some images, and *adds to it* in others. The reason is the difference between `CMD` and `ENTRYPOINT`.

## Your Task

Build the same app both ways and see the difference with your own eyes.
