## Step 3 — Make the Cage Self-Healing

A killed container should come back. Add Docker's automatic restart policy:

```bash
docker rm -f caged
docker run -d --name hungry2 --memory 256m --cpus 0.5 --restart on-failure alpine:3.19 \
  sh -c 'awk "BEGIN{while(1){for(i=0;i<100000;i++)a[i]=\"x\"*1000;}}" 2>/dev/null || while true; do :; done'
sleep 3
docker ps --filter name=hungry2 --format '{{.Names}} {{.Status}}'
```

```{{exec}}
```

Watch the Status for a moment — it restarts, eats, gets killed, restarts. That loop is fine for this lab (and normal for flaky apps), but it is also a signal: **if a container keeps OOMing, the app needs a real fix or a bigger cage**, not just restarts.

Check how many times it died:

```bash
docker inspect hungry2 --format 'RestartCount={{.RestartCount}} OOMKilled={{.State.OOMKilled}}'
```

```{{exec}}
```

Close the lab:

```bash
docker rm -f hungry2
```

```{{exec}}
```

**The production pattern:** limits + `--restart on-failure` + a healthcheck (Level 2) = self-healing with a paper trail.

### Hint

{{hint:In compose the same limits are written as deploy.resources.limits (or mem_limit/cpus in classic compose) — same cage, file form.}}
