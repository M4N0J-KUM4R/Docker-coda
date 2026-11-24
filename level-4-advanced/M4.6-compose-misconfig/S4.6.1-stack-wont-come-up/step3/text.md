## Step 3 — Error 3: The Healthcheck That Can Never Pass

`worker` waits for `db` to be *healthy* — and db's healthcheck tests for a file that never exists:

```bash
cd /tmp/s461 && docker compose ps
docker compose up -d 2>&1 | tail -3
```

```{{exec}}
```

`db` shows `(health: starting)` then `(unhealthy)`; `worker` never starts. Watch the health verdict live:

```bash
sleep 4; docker compose ps
```

```{{exec}}
```

Two possible truths: (a) the healthcheck is *wrong*, or (b) the app is *really* unhealthy and healthcheck is honest. Fix the check to test something real — here, "the sleep process is alive":

```bash
sed -i 's|test -f /tmp/never|kill -0 1|' compose.yaml
docker compose up -d 2>&1 | tail -3
docker compose ps
```

```{{exec}}
```

All three services `(healthy)` / running. `worker` finally came up — `depends_on: service_healthy` did its job once the check was honest.

### Hint

{{hint:'starting → unhealthy' with a still-running container = the check, not the app. 'exited' + unhealthy = the app. Read both columns before blaming either.}}
