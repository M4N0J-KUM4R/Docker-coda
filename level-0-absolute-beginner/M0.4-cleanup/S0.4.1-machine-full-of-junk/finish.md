## What Actually Happened

You surveyed a messy Docker host, identified what was useful, removed what wasn't, and ran
`docker system prune` to clean up everything Docker wasn't actively using. The machine went from "7
containers and 7 images, lots of junk" to "0 containers and 2 images, no junk".

Along the way you used:

- `docker ps -a` to survey containers
- `docker images` to survey images
- `docker stop $(docker ps -q)` to stop all running containers in one command
- `docker rm $(docker ps -aq)` to remove all containers in one command
- `docker rmi <image>` to remove images, learning that Docker enforces dependency order
- `docker system prune -f` to clean up dangling stuff that doesn't show up in ps or images
- `docker system df` to verify disk usage

## Why This Matters

In real environments, this cleanup is not optional. It's hygiene. Every Docker host accumulates
junk:

- Stopped containers from experiments that were never cleaned up
- Old images from previous deployments that are no longer used
- Dangling build layers from intermediate `docker build` steps
- Orphaned volumes from containers that were removed without `-v`

If you don't clean up regularly, the disk fills up. When the disk fills up on a Docker host, weird
things happen: containers fail to start, builds fail with cryptic errors, the daemon itself can
crash. I've seen production incidents caused by "no space left on device" on a Docker host that
nobody had pruned in months.

The professional pattern is:

- After every debugging session, run `docker rm` on the containers you created
- Periodically (daily in CI, weekly on dev machines) run `docker system prune -f`
- Before any deployment, check `docker system df` to see how much reclaimable space there is

In Level 3, you'll learn how to automate this with `docker system prune --filter "until=24h"` to
prune only stuff older than 24 hours, so you don't accidentally delete something a colleague is
actively using.

## Break It

Want to see what happens when the disk really fills up?

Run this (it's safe — it just generates a big file inside a container):

```bash
docker run --rm -d --name disk-spammer alpine:3.19 sh -c 'dd if=/dev/zero of=/tmp/bigfile bs=1M count=500; sleep 30'
```

This creates a 500MB file inside the container. Then check disk usage:

```bash
docker system df
```

You'll see the container is taking up disk. After 30 seconds, the container exits and is
auto-removed (`--rm`). The disk is reclaimed.

In a real scenario, a misbehaving app could write gigabytes to its container filesystem.
`docker system df` is how you spot this before it becomes an incident.

## Think About This

`docker system prune` removes stopped containers, dangling images, and unused networks. But it does
NOT remove volumes by default. Why?

(Hint: volumes are where persistent data lives. A database's data files. An app's user uploads.
Removing a volume accidentally would mean losing real data. Docker is conservative about volumes —
you have to opt in with `--volumes`.)

But what if a volume was created by a container that's now been removed? The volume still exists,
just sitting there. That's an "orphaned volume" — and it's a common source of wasted disk space in
production. We'll cover volume cleanup in Level 3.

## Challenge

Set up a weekly cron job on your local machine (or a systemd timer, if you prefer) that runs:

```bash
docker system prune -f --filter "until=168h"
```

This removes anything older than 168 hours (7 days) that's not in use. The `--filter "until=..."`
protects recently-created things that might still be needed.

(You don't have to actually set up the cron job for this challenge — just write the command down
somewhere you'll remember it. Or bookmark `docker system prune --help` so you can look up the flags
later.)

## Success Criteria

- You surveyed the mess with `docker ps -a` and `docker images` before deleting anything
- You stopped all running containers in one command
- You removed all stopped containers in one command
- You removed unwanted images, handling the "image has dependent child images" error
- You ran `docker system prune -f` to clean up dangling resources
- You verified the final state with `docker system df`
- The machine now has only `nginx:alpine` and `python:3.11-slim` as images, and zero containers

## Level 0 Complete

You've reached the end of Level 0 — Absolute Beginner. You should now be able to:

- Explain why Docker exists (the works-on-my-machine problem)
- Run a container (foreground and detached)
- Pull images from Docker Hub
- Use `docker ps`, `docker ps -a` with filters and formats
- Read container logs (past and live)
- Stop, remove, and clean up containers and images
- Use `docker system prune` for deep cleanup

You're ready for Level 1 — Foundations. In Level 1, you'll go deeper: images and containers (the
photograph vs prints analogy formalized), tags and registries, port mapping, volumes (data that
survives container restarts), and the difference between `docker run` and `docker exec`.

Next up: **S1.1.1 — Where Did That File Come From? (image contents)**. You'll exec into a running
container and inspect its filesystem — discovering where image files actually live.
