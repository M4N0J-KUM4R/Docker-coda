## Situation

Alert: checkout is failing. The web app cannot reach its database. Both containers are "running". Customers wait. This is the most common multi-container incident — and it has a short, learnable checklist.

## Your Task

Diagnose the outage from the four classic causes — wrong network, wrong name, wrong port, app not listening — and fix it.

## What You Already Know

From S4.2.2 — Bind-Mount Permission Hell — you already know:

- `docker run --rm -v /tmp/s422-share:/work --user 1000 alpine:3.19 sh -c 'ls -ln /work; echo new > /work/app.txt'`
- `docker run --rm -v /tmp/s422-share:/work alpine:3.19 sh -c 'echo rootie > /work/rootfile.txt'`
- `docker run --rm -v /tmp/s422-share:/work --user 1001 alpine:3.19 sh -c 'echo from-container > /work/app.txt'`


