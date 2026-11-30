## What Actually Happened

- Apps that log to stdout give their logs to Docker for free.
- `docker logs` reads one container. Redirects let you join many containers into one file.
- `docker logs -f` streams live lines; two followers into one file is a tiny central log.

## Why This Matters

An incident is a story spread over many containers. If the story lives in 10 places, you lose time —
and time is what an incident costs. One central place turns 10 searches into 1.

## Break It

Run a container that writes its logs to a file inside itself
(`sh -c 'echo hi > /inside.log; sleep infinity'`). Try `docker logs` on it — empty. The log dies
with the container.

## Think About This

Big teams use a log shipper (Fluent Bit, Vector) or a platform (Loki, ELK, Datadog) so this happens
for every container automatically. What would you want to search for after yesterday's outage?

## Challenge

Give each log line a timestamp and the app name in the same format (`2026-01-01 app1: ...`), so a
grep can follow one customer across both apps.

## Success Criteria

- You can redirect `docker logs` (and know why `2>&1` matters).
- You can stream live logs from several containers into one place.
- You always make apps log to stdout.

## Next up

S5.2.2 — Expose a /metrics Endpoint and Scrape It.
