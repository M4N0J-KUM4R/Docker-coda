## What Actually Happened

- Docker said "Up" because the process was alive. That is all "Up" means.
- A health check is a small command Docker runs inside the container. If it passes, the app is
  "healthy". If it keeps failing, the app is "unhealthy".
- When the app froze, only the health check noticed.

## Why This Matters

In real work, "the container is running" and "the app works" are different things. Load balancers,
restarts and rollbacks all listen to health checks. Without one, a frozen app gets customer traffic
forever.

## Break It

Run a container with a health check that always fails:
`docker run -d --name s511-bad --health-cmd="false" busybox:latest sleep infinity` Check its status
after a few seconds.

## Think About This

What should a health check test? A good one tests something the customer cares about (the app
answers), not just "the process is alive".

## Challenge

Make the health check call the app itself: serve a file with busybox httpd and use
`--health-cmd="wget -qO- http://localhost:8080/ || exit 1"`.

## Success Criteria

- You can add a health check with `--health-cmd`.
- You can read the status with `docker inspect`.
- You know "healthy" comes from Docker testing, not from the process being alive.

## Next up

S5.1.2 — Choose the Right Restart Policy: what should Docker do when a container dies?
