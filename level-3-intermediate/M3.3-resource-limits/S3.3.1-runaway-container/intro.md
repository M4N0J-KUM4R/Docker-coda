## Situation

One buggy container eats memory without limit — and because nothing stops it, the *whole machine* slows down and other services die with it. One bad tenant, every neighbour evicted.

## Your Task

Watch an unlimited container misbehave, then cage it with memory and CPU limits — and see what happens when it hits the cage.

## What You Already Know

From S3.2.1 — Logs Are a Stream, Not a File — you already know:

- `docker logs logs-good`
- `docker exec logs-bad cat /var/log/app.log`
- `docker rm -f logs-bad`


