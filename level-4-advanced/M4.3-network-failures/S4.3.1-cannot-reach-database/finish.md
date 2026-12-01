## What Actually Happened

1. The two containers shared no network — the name book had no entry, so the app could not even find
   the database.
2. `docker network connect` built the missing wall-door; the name resolved and 5432 answered.
3. Two quieter causes lurked behind: wrong port in config, and 'started but not ready' with no
   healthcheck.

## Why This Matters

Multi-container outages are almost always one of five things, in the same order. The checklist turns
a stressful channel thread into a mechanical scan — and each check produces _evidence_ you can
paste, not a guess.

## Break It

Break it in reverse: fix the network but leave the port wrong in the app config — the ping passes
and the app still fails. Ping success is _not_ app success; only the app's own protocol check
(psql/nc on the real port) closes the incident.

## Think About This

- Compose hides cause 1 (one shared network) — why can it still bite? (Custom `networks:` blocks per
  service, or an app pointing at `localhost` instead of the service name.)
- Which of the five causes would a _mesh/service-discovery_ tool eliminate? (Only cause 1 — config,
  auth and readiness stay yours.)

## Challenge

Recreate the lab with compose: web, db, two networks, a deliberately wrong `DB_PORT=3306` env, no
healthcheck. Fix it purely by editing the file (networks, port, healthcheck +
`depends_on: condition: service_healthy`), and bring it green with one `up`.

## Success Criteria

- You can run the five-check runbook from memory under pressure.
- You can distinguish 'bad address', 'refused', and 'timeout' — and jump straight to the right
  check.

## Next up

S4.3.2 — A can talk to B but not to C. Same machine!
