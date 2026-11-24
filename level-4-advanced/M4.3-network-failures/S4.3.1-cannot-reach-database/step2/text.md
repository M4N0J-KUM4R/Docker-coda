## Step 2 — Cause 2: Wrong Port

Names fixed, now the port. Try the *actual database port* and a deliberately wrong one:

```bash
docker run --rm --network shop-backend alpine:3.19 sh -c \
  'nc -z -w2 db-1 5432 && echo "5432 OPEN" || echo "5432 closed"; \
   nc -z -w2 db-1 3306 && echo "3306 OPEN" || echo "3306 closed"'
```

```{{exec}}
```

5432 (postgres) open, 3306 (mysql) closed — if your app config said 3306 "because that's what a database port is", this was your incident. Check what the container *really* listens on:

```bash
docker inspect db-1 --format '{{json .Config.ExposedPorts}}'
```

```{{exec}}
```

**In simple words:** the port lives in the app's config (`db:5432`), the *image* only documents it. A wrong port in an env var is the sneakiest cause — the network is perfect, the app is perfect, one digit is wrong.

### Hint

{{hint:nc -z probes a port without logging in. Closed = nothing listening; filtered/timeout = firewall or wrong network.}}
