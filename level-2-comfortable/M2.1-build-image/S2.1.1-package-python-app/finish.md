## What Actually Happened

1. A `Dockerfile` is a build recipe: start from a base, add files, install dependencies, name the
   start command.
2. `docker build` turned it into an image tagged `myapp:1.0`.
3. A container from your image ran your app, and the image itself can travel (save/load or
   push/pull).

## Why This Matters

This is the core loop of every team that uses Docker: write a Dockerfile once, and everyone —
teammates, CI, servers — runs the exact same thing. The "install these 14 things first" README
becomes one command.

## Break It

Change `CMD ["python", "app.py"]` to `CMD python app.py` (shell form) — it still works! Both forms
run. The real difference comes in the next scenario, where arguments get involved.

Also try building from an empty folder: `docker build` answers "failed to read dockerfile" — the
recipe must be named exactly `Dockerfile`.

## Think About This

- Why copy `requirements.txt` in a separate step _before_ `COPY . .`? (Hold that thought — it is the
  whole next scenario.)
- What is the difference between `RUN` (runs while building) and `CMD` (runs when a container
  starts)?

## Challenge

Add a `LABEL maintainer="you@example.com"` line and rebuild as `myapp:1.1`. Check it with
`docker inspect myapp:1.1 --format '{{json .Config.Labels}}'`. You just released version 1.1.

## Success Criteria

- You can write a 6-line Dockerfile from memory and explain each line.
- You can build, run, and share your own image.

## Next up

S2.1.2 — CMD vs ENTRYPOINT: which one when?
