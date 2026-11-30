## What Actually Happened

1. `docker-compose config` parses and normalizes the file — always the first stop.
2. Port collision: the host side moves (you never kill teammates' containers to deploy yours).
3. Image typo: pull errors name the exact reference — compare characters, fix, up.
4. Health gate: a check that can never pass keeps `depends_on: service_healthy` closed forever; fix
   the check to test something true.

## Why This Matters

Compose files are code, and code fails in classes. Knowing the three big classes (ports, images,
health) and reading errors in ladder order turns "the stack won't come up" into a five-minute fix —
and `compose config` in CI catches half of them before anyone runs anything.

## Break It

Fix the healthcheck to something _always false_ (`test: ["CMD", "false"]`) and watch the same
stuck-depends*on symptom with an honest-looking config. Symptom ≠ cause; always read what the check
\_tests*, not just that it exists.

## Think About This

- Why did compose leave the healthy services running after the worker failed? (Per-service failure
  semantics — down removes the set, failures are scoped. Useful for retry-without-teardown.)
- When is a healthcheck _too_ honest? (One that hits real dependencies turns a database blip into
  your app being marked down — layered checks need care.)

## Challenge

Add a fourth bug for a teammate: bind-mount a file that doesn't exist (compose creates a _directory_
in its place — the classic). Let them find it with the ladder. Swap roles and solve theirs.

## Success Criteria

- You reach for `docker-compose config` before your own eyes.
- You classify compose failures into ports / images / health and fix each in place.

## Next up

S4.7.1 — Scan your images for known vulnerabilities and fix what you find.
