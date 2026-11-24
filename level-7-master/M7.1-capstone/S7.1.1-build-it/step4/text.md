Reliable and observed. Recreate the container with a health check and log limits:

```bash
docker rm -f s711-web
docker run -d --name s711-web --network s711-net -p 8081:8000 \
  -v s711-data:/data --restart unless-stopped \
  --health-cmd 'wget -q -O /dev/null http://localhost:8000 || exit 1' \
  --health-interval 5s \
  --log-opt max-size=10m --log-opt max-file=3 \
  s711-web:v1
sleep 7
docker inspect -f '{{.State.Health.Status}}' s711-web
```

`healthy` plus bounded logs: the app reports its own truth and can never eat the host's disk with logs.

```{{exec}}
```

### Hint

{{hint:If the status is "starting", wait one more interval. "starting" is not "healthy".}}
