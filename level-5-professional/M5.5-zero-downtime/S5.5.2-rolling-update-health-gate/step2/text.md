Now run the broken build. From the outside it looks fine — nginx is running, port open. But its /healthz page is missing, so the check fails.

```bash
docker run -d --name s552-bad --network s552-net s552-web:broken
sleep 8
docker inspect -f '{{.State.Health.Status}}' s552-bad
docker ps --filter health=unhealthy
```

The broken container shows `unhealthy`. This is your gate: never send users to an unhealthy container.

```{{exec}}
```

### Hint

{{hint:A crashed process shows instantly. A broken-but-running app only shows up in a health check — that is the failure mode that hurts.}}
