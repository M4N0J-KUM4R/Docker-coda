## Step 4 — Close It and Upgrade the Deploy

Turn the lesson into deploy hardening:

```bash
docker rm -f fixed crasher2
docker rmi crash-a crash-b crash-c 2>/dev/null
```{{exec}}

Two permanent upgrades for your real deploys:

1. **Fail fast, loudly:** CI runs the image once (`docker run --rm image /bin/true`-style smoke
   test) so a crash image never ships.
2. **Watch restart loops:** `docker ps` shows `Restarting (1) 3 seconds ago` — that line _is_ the
   alarm; alert on it.

Postmortem line for your catalogue:

> "Container exited instantly; evidence via docker logs + exit code on the stopped container; three
> causes catalogue: missing file (1), no long-running process (0), bad entrypoint (127)."

### Hint

> **Hint:** Orchestrators (compose, k8s) call this CrashLoopBackOff — same disease, fancier name.
> You already diagnose it.
