## Situation

Timeline from the incident channel: 10:02 "db feels slow". 10:07 "api throwing timeouts". 10:09 "worker also down". 10:15 everything is down. One slow database — and three dead services. Nobody understands the chain. You will reconstruct it, step by step, from logs.

## Your Task

1. Rebuild the timeline: which service failed FIRST, from log timestamps.
2. Find the amplifier: why one slow db took everything down.
3. Fix the chain: backoff in the apps, a CPU limit on the db — and prove recovery.

## What You Already Know

From S6.4.2 — The Compose Stack Comes Up Fine 80% of the Time. Find the Race. — you already know:

- `docker-compose -p s642 -f /tmp/s642/docker-compose.yml down >/dev/null 2>&1`


## How Experts Think

Cascading failures are never one bug. They are one slow thing PLUS something that turns slow into dead (retries with no waiting, no limits). Find the slow thing AND the amplifier.
