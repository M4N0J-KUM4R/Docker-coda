Now break the app. Delete the ready file inside the container:

```bash
docker exec s511-app rm /app-ready
```

Wait about 8 seconds (Docker needs a few failed checks), then look again:

```bash
docker inspect -f '{{.State.Health.Status}}' s511-app
```

It says "unhealthy". Now the truth is visible. A restart tool could act on this.

Note: the process is still running. Only the health check knows something is wrong.

```{{exec}}
```

### Hint

{{hint:You only removed the marker file. The sleep process keeps running — that is exactly why "Up" was never enough.}}
