## What Actually Happened

1. Stopped containers keep their logs and exit code — interrogate them, never just re-run.
2. `--entrypoint sh` override gives you a shell inside any crashing image.
3. The three classics: crash on startup (exit 1), succeeded-and-quit (exit 0, no long-running
   process), bad entrypoint (exit 127).

## Why This Matters

"Container exits immediately" is a top-3 Docker support question, and every answer is in the
corpse's evidence. The exit-code table (1 / 0 / 125 / 126 / 127) plus logs solves 90% in under a
minute — and the smoke-test habit prevents it from shipping at all.

## Break It

Delete a stopped container before reading its logs — evidence destroyed, your own fault. That is why
incident runbooks say "collect, then clean".

## Think About This

- Why does `docker run -it --entrypoint sh image` work even when the app is broken? (The shell
  replaces the broken entrypoint; image contents are untouched.)
- Your compose service exits instantly _only in prod_ — what differs? (Config! Env vars, mounted
  files. Same triage, plus `docker-compose exec` on a healthy sibling.)

## Challenge

Build an image whose app exits 1 only when an env var is missing (sh -c '[ -n "$REQUIRED" ] || {
echo missing; exit 1; }'). Run it three ways — without the var, with it, and overriding with sh —
and predict each exit code before running.

## Success Criteria

- You can diagnose any fast-exiting container from its stopped evidence.
- You know the 1/0/127 table by heart.

## Next up

S4.2.1 — The app can't write to its own data directory.
