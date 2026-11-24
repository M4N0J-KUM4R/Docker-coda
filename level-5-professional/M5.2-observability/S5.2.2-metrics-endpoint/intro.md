## Situation

Logs tell you stories. Numbers tell you trends. Your manager asks: "How many orders did we make this hour? Is that normal?" You have no answer. The app knows the number, but nothing reads it out.

The fix is a `/metrics` page: the app writes its own numbers there, and a machine reads them every few seconds. That is how Prometheus-style monitoring works.

## Your Task

1. Serve a `/metrics` page from a container.
2. Add a new counter to it.
3. Scrape it every few seconds into a history file.

## What You Already Know

From S5.2.1 — Centralize Logs From All Containers in a Stack — you already know:

- `docker run -d --name s521-app1 busybox:latest sh -c 'while true; do echo "app1: order created"; sleep 2; done'`
- `docker ps --filter name=s521-`
- `docker logs s521-app1 > /tmp/s521-logs/all.log 2>&1`


