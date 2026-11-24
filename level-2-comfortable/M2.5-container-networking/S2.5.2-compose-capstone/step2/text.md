## Step 2 — Save Data Through the Name Door

From the app container, reach the database **by name** (Module M2.5.1 in action) and leave a message in it:

```bash
docker compose exec app sh -c \
  'apk add --no-cache postgresql16-client >/dev/null 2>&1; \
   echo "student message" | psql -h db -U postgres -c "CREATE TABLE IF NOT EXISTS notes(line text);"'
docker compose exec app sh -c \
  'echo "milk, eggs" | psql -h db -U postgres -c "INSERT INTO notes VALUES ('\''milk, eggs'\'');"'
```

```{{exec}}
```

If the client install is unavailable offline, verify from the db container instead:

```bash
docker compose exec db psql -U postgres -c "SELECT * FROM notes;"
```

```{{exec}}
```

One row: `milk, eggs`. Note what just happened: the app reached `db` — a *name*, resolved by Docker's DNS — and wrote through it. Real apps do exactly this with `db:5432`.

### Hint

{{hint:-h db means "connect to host db" — compose service name = hostname. No IP in sight.}}
