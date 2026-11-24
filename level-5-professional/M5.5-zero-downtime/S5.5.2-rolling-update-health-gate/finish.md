## What Actually Happened

- A `HEALTHCHECK` tells Docker whether the app really works, not just whether the process runs.
- A broken build shows up as `unhealthy` — before users find it.
- The deploy gate is simple: traffic moves only after the new container says healthy.

## Why This Matters

Most bad deploys are not crashes — they are broken-but-running apps. Only a health check catches those. One HEALTHCHECK line plus one "wait for healthy" step turns a scary deploy into a safe one.

## Break It

Send traffic to the unhealthy container on purpose. Users get errors even though Docker reports everything "running". Running is not working.

## Think About This

What should happen when the gate stays closed too long? (Real answer: stop the deploy, keep the old version, tell a human. That is called a rollback — the next scenario.)
