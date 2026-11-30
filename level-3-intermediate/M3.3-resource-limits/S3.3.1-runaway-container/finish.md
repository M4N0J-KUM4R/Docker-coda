## What Actually Happened

1. Without limits, one container may consume the whole machine — every neighbour suffers.
2. `--memory` / `--cpus` build a kernel-enforced cage; touching the memory ceiling brings a hard
   `OOMKilled`.
3. `--restart on-failure` turns a kill into a self-healing loop — while RestartCount becomes your
   alert signal.

## Why This Matters

This is how "one noisy service" incidents are prevented before they happen. Kubernetes, compose and
every orchestrator use the same concepts (limits/requests, OOMKilled, restartPolicy) — the cage you
built here _is_ the production one.

## Break It

Run two caged containers and a heavy one on the same machine; watch `docker stats` — neighbours stay
flat while the caged one burns its ceiling. Then remove the limit from the heavy one in your mind
and picture the shared server.

## Think About This

- Your app is _legitimately_ growing — should the limit be raised or the app fixed? (Know your app's
  real curve; limits make leaks visible early instead of invisible until midnight.)
- Why is OOMKilled a _good_ failure mode? (Fast, contained, obvious in `docker inspect` — far better
  than a silently dying server.)

## Challenge

Write the cage in compose for the Level 2 capstone: `mem_limit: 256m`, `cpus: 0.5` on the app, up
it, and verify with `docker-compose ps` + `docker stats`. Then `docker-compose down`.

## Success Criteria

- You can cage any container with memory and CPU limits.
- You can read OOMKilled and RestartCount from `docker inspect`.

## Next up

S3.4.1 — Your container is running as root. All of them are. That is a problem.
