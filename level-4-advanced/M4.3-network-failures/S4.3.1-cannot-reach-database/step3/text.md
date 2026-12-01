## Step 3 — Causes 3 & 4: Auth and "Is the App Even Ready?"

Network and port are fine — but apps can still refuse. Try a real database login:

```bash
docker run --rm --network shop-backend postgres:16-alpine \
  psql -h db-1 -U postgres -c 'SELECT 1;' 2>&1 | head -3
```{{exec}}

If it asks for a password or reports `password authentication failed` — cause 3: _credentials_, not
networking. (In this lab the env `POSTGRES_PASSWORD=studentpw` set it; real apps read theirs from
secrets.)

Cause 4 is the cruellest: the db container is "Up" but _the database inside is still starting_
(postgres takes seconds; init scripts take minutes). There is no error to find — you connected too
early. The cure is a **healthcheck** and waiting for _ready_, not for _started_:

```bash
docker inspect db-1 --format '{{json .Config.Healthcheck}}'
```{{exec}}

Empty — this container has none (compose could add one). Your runbook grows: name → port → auth →
ready.

### Hint

> **Hint:** 'the connection was refused immediately' often means 'not ready yet'. Retry with backoff
> beats instant fail.
