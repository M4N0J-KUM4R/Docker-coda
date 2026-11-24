## Situation

A customer says "your checkout fails sometimes". Support cannot reproduce it. Load tests pass. The team has a theory ("it's the network") and no facts. Your job: reproduce the failure locally, catch it, name it, kill it.

## Your Task

1. Fire many requests and COUNT the failures — make the invisible failure visible.
2. Get evidence from the server's own logs while requests are failing.
3. Read the server code, find the cause, fix it, and prove zero failures.

## What You Already Know

From S6.3.1 — Memory Usage Climbs Steadily Over 6 Hours. The Host OOMs Eventually. — you already know:

- `docker stats --no-stream --format '{{.Name}} mem={{.MemUsage}}' s631-worker`
- `docker rm -f s631-worker`


## How Experts Think

Intermittent bugs die under volume. One request hides; one hundred requests cannot. Count, then bisect, then read code with the failure already in your hands.
