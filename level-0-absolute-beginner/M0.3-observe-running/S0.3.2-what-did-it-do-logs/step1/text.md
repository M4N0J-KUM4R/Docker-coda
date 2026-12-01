# Step 1 — Read a Container's Logs

When you run a container with `-d`, Docker captures the container's stdout and stderr and stores
them. You can read them any time with `docker logs`.

## Try this

```bash
docker logs logs-nginx
```{{exec}}

## What you should see

nginx's startup output:

```
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2025/01/01 12:00:00 [notice] 1#1: using the "epoll" event method
2025/01/01 12:00:00 [notice] 1#1: nginx/1.25.3
2025/01/01 12:00:00 [notice] 1#1: start worker process
```

That's everything nginx printed to stdout and stderr since it started.

## The mental model

Think of `docker logs` like reading a transcript of what a container said. The container is a person
in another room — you can't hear them in real time, but every word they say is being written down.
`docker logs` reads the transcript.

## Try a stopped container

The hello-world container in this scenario is stopped (it exits after printing). Can you still read
its logs?

```bash
docker logs logs-hello
```{{exec}}

Yes — you should see the "Hello from Docker!" message even though the container is no longer
running. Docker stores the logs even after the container stops.

## When you've read both containers' logs

Click "Next" to follow logs in real time.

---

## Hints

### Hint 1

The command is `docker logs <name>`. You can use the container name or ID.

### Hint 2

If you get "Error: No such container", check the container name with `docker ps -a`.

### Hint 3

The logs are the container's stdout and stderr. Even if the container has stopped, the logs are
preserved.

### Hint 4

Exact commands:

```
docker logs logs-nginx
docker logs logs-hello
```
