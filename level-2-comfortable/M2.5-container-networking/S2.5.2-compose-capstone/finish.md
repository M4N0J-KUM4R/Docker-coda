## What Actually Happened

1. One compose file declared the whole stack: postgres, an app, a named volume, `depends_on`.
2. The app reached the database through the private network by service name (`-h db`).
3. Data written to `/var/lib/postgresql/data` landed in the `db-data` volume and survived `down` +
   `up`.

## Why This Matters

This is, in miniature, how production apps are structured: stateless services that talk by name,
state in volumes, everything declared in files that live in git. Take this file to a team and they
can run your app. Level 3 adds the painful part: when it breaks, and how to find out why.

## Break It

Run `docker-compose down -v` — the volume is deleted and the note with it. `-v` is the "I mean it"
flag. Also try removing `depends_on` and running `up` — usually fine, but on a slow machine the app
may start before the database accepts connections; real apps need retry logic, not just ordering.

## Think About This

- Why is `POSTGRES_PASSWORD` in the file okay here and not okay at work? (Labs get thrown away;
  production secrets go to secret stores.)
- Where would you add a healthcheck so `depends_on` waits for "database _ready_", not "database
  _started_"?

## Challenge

Add a `cache` service (redis:alpine) and a `viewer` (alpine) service. From viewer, reach _both_ db
and cache by name. Then rebuild the stack with `docker-compose up -d --force-recreate` and confirm
both services reconnect. You are now dangerous.

## Success Criteria

- You can write a multi-service compose file with a named volume from memory.
- You can prove data survives a full stack rebuild.

## Next up

Level 3 — Intermediate Engineer: debugging, logs, limits, security, and real networking depth.
