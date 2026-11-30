## What Actually Happened

A slow db met two clients that retry instantly and one host with no limits. The retries multiplied
the load exactly when the db could least afford it. Timeouts spread like fire because every client's
panic became the next client's problem.

## Why This Matters

Cascades are the most expensive failure shape in distributed systems: small cause, total outage. The
two defenses are cheap — backoff in clients, limits on resources — and both must exist BEFORE the
incident.

## Break It

Delete the `sleep 5` from api.sh, rebuild, and watch the cascade return within a minute. Then delete
the db's `--cpus` and watch it get worse. Each amplifier you remove buys real minutes of survival.

## Think About This

Design a circuit breaker in words: after N failed retries, the client should STOP for a while and
serve a fallback. Where in your stack would that pattern have saved last quarter's worst outage?
