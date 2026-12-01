## What Actually Happened

When a container runs, anything it writes to stdout or stderr is captured by Docker and stored as
the container's logs. Even when the container is detached (run with `-d`), the output goes to this
log buffer — not to your terminal.

`docker logs <name>` reads that buffer. With `--follow`, it keeps reading as new lines arrive. With
`--tail N`, you limit to the last N lines. With `--timestamps`, you get precise timing. With
`--since Xm`, you filter by time.

You can read the logs of running containers AND stopped containers. The logs persist as long as the
container exists. Once you `docker rm` the container, the logs are gone too.

## Why This Matters

In production, container logs are usually the only way to debug a misbehaving service. You can't
`docker exec` into a hardened production container (you'll learn why in Level 5). You can't SSH into
the container (containers don't run sshd). Logs are the window.

Every incident response starts with: "Show me the logs." The standard pattern is:

```bash
docker logs --tail 100 --follow <name>
```

This shows you the last 100 lines, then streams new ones. You watch for errors. When you see one,
you stop following (Ctrl+C) and start investigating.

The `--timestamps` flag is critical for correlating logs across containers. If container A says
"error at 14:23:01" and container B says "I restarted at 14:23:00", you need timestamps to figure
out the order of events.

## Break It

Want to see what happens when logs grow without limit?

Run this (warning: it generates a lot of output):

```bash
# Generate a log line every 100ms for 30 seconds
docker run --rm --name log-spammer alpine:3.19 sh -c 'i=1; while [ $i -lt 300 ]; do echo "spam line $i"; i=$((i+1)); done' 2>&1 | wc -l
```

That's 300 lines in a few seconds. In a real system, a chatty app can generate gigabytes of logs.
Docker stores these in `/var/lib/docker/containers/<id>/<id>-json.log` on the host. Without log
rotation, this file grows forever. We'll cover log limits in Level 3 — for now, just be aware that
"logs are free" is a lie.

## Think About This

You have two containers running the same web app — `web-blue` and `web-green`. A user reports "the
site was slow at 3pm yesterday." How would you investigate?

(Hint: `docker logs --since 2025-01-15T15:00:00 --until 2025-01-15T15:30:00 web-blue` — both
`--since` and `--until` accept RFC3339 timestamps. You'd check both containers and correlate by
timestamp.)

But what if you have 50 containers, not 2? You can't `docker logs` each one individually. That's why
production systems ship logs to a central place (Elasticsearch, Loki, CloudWatch) instead of relying
on `docker logs`. We'll cover that in Level 5.

## Challenge

Stop the `logs-noisy` container and check its logs one more time:

```bash
docker stop logs-noisy
docker logs logs-noisy
```

Notice you can still read the logs of the stopped container. Now remove it:

```bash
docker rm logs-noisy
docker logs logs-noisy
```

You'll get an error: "No such container". When the container is removed, its logs are gone forever.

Then clean up the rest:

```bash
docker rm -f logs-nginx logs-hello
```

## Success Criteria

- You read the logs of a running container with `docker logs`
- You read the logs of a stopped container (they persist)
- You followed logs in real time with `--follow`
- You limited output with `--tail`, added timestamps with `--timestamps`, filtered by time with
  `--since`
- You understand that logs are lost when the container is removed

Next up: **S0.4.1 — The Machine is Full of Junk, Clean It Up (Level 0 Capstone)**. You'll combine
everything from Level 0 — `docker ps`, `docker stop`, `docker rm`, `docker images`, `docker rmi`,
`docker system prune` — to clean up a machine that's been used and abused.
