## Situation

A security auditor reads your setup and asks one question: "If an attacker gets into this container, what can they change?" The honest answer today: everything — the container's file system is writable. An attacker who gets in can replace your app's files with their own.

The fix is one flag: run the whole file system read-only, and open write access only where the app truly needs it.

## Your Task

1. Run a container normally and prove any file can be changed.
2. Run it with `--read-only` and watch writes fail.
3. Add a small writable tmpfs so the app can still work.

## What You Already Know

From S5.3.1 — Convert a Fat Python Image Into a Distroless One — you already know:

- `docker images s531-fat`
- `docker run --rm s531-fat sh -c "python --version && which vim curl"`
- `docker images s531-slim s531-fat`


