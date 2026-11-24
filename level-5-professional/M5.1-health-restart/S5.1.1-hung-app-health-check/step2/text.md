Tell Docker how to test the app. The test: does `/app-ready` exist?

Stop the old container and run a new one with a health check:

```bash
docker rm -f s511-app
docker run -d --name s511-app \
  --health-cmd="test -f /app-ready" \
  --health-interval=3s \
  -v /tmp/s511/start.sh:/start.sh \
  busybox:latest sh /start.sh
```

Wait about 5 seconds, then read the health status:

```bash
docker inspect -f '{{.State.Health.Status}}' s511-app
```

It should say "healthy". Docker now tests the app every 3 seconds.

```{{exec}}
```

### Hint

{{hint:The first check takes a few seconds. If the status says "starting", wait and check again.}}
