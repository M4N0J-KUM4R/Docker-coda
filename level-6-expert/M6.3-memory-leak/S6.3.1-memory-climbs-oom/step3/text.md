You cannot fix the app bug from here — but you CAN stop it from killing the host. Cap the container's memory and let Docker restart it when it hits the ceiling:

```bash
docker rm -f s631-worker
docker run -d --name s631-worker --memory 64m --restart unless-stopped s631-worker
for i in 1 2 3; do docker stats --no-stream --format '{{.Name}} mem={{.MemUsage}}' s631-worker; sleep 10; done
docker inspect -f 'restarts_done_by_policy: restarts={{.RestartCount}} oom={{.State.OOMKilled}}' s631-worker
```

Now the leak can hurt one container, which restarts — not the host, which would take every other service down with it. The real fix (finding the growing string in the code) goes to the app team, with your numbers attached.

```{{exec}}
```

### Hint

{{hint:--memory + --restart unless-stopped is the standard containment for leak-suspect workloads.}}
