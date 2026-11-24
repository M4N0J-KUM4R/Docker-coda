A health check is a small command Docker runs inside the container every few seconds. If it exits 0, the container is "healthy". Anything else is "unhealthy".

```bash
docker run -d --name s552-good --network s552-net s552-web:good
sleep 6
docker inspect -f '{{.State.Health.Status}}' s552-good
```

`healthy` means: nginx is really answering on the health page. Docker knows more than "the process runs" — it knows "the app works".

```{{exec}}
```

### Hint

{{hint:Without a HEALTHCHECK, Docker only knows if the process is alive — a hung app would be "running" forever.}}
