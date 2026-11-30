## What Actually Happened

1. Logs showed the app stuck "waiting for lock" before serving.
2. `docker top` / `stats` showed the process alive but spinning — "running" ≠ "working".
3. A sidecar probe (shared network namespace) proved the port was never opened.
4. Restart restored nothing — the honest report was: deadlock before bind, needs a code fix.

## Why This Matters

The logs → processes → port order works on every containerized app, any language, any stack. It
turns "it's down" panic into a 3-minute evidence-gathering routine, and the written cause is what
separates an operator from a firefighter.

## Break It

Run `docker restart` twice more — still stuck. Then exec in and kill the process:
`docker exec shop-api kill -9 1`… the whole container dies (PID 1 is the app). Now you know why
signals to PID 1 are special.

## Think About This

- Why did the port probe from a sidecar work when the image had no tools? (Same network namespace,
  different filesystems.)
- What would a `healthcheck` have added here? (Docker would mark it unhealthy automatically —
  compose `depends_on: condition: service_healthy` builds on exactly this.)

## Challenge

Recreate the lab, but before looking at logs, write down your three guesses. Then verify each with
logs/top/probe. Calibrating your instincts is the fastest way to level up.

## Success Criteria

- You can run the 5-step triage from memory.
- You can write a one-sentence incident cause with evidence.

## Next up

S3.1.2 — What exactly did the container change on its file system?
