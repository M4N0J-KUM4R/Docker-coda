This is the web server. If it dies, it must come back. Run it with `--restart always`:

```bash
docker run -d --name s512-web --restart always busybox:latest sleep infinity
```

Now play the crash. Kill it hard:

```bash
docker kill s512-web
```

Wait 2 seconds, then look:

```bash
docker ps --filter name=s512-web
```

The container is back. Docker restarted it on its own. Check how many times it restarted:

```bash
docker inspect -f '{{.RestartCount}}' s512-web
```

```{{exec}}
```

### Hint

{{hint:docker kill stops the process the hard way. With --restart always, Docker treats that as a crash and starts the container again. A normal `docker stop` would NOT restart it — a stop is always a human decision.}}
