Run it the way Level 5 taught you: its own network, a named volume, a fixed port, a restart policy.

```bash
docker network create s711-net
docker volume create s711-data
docker run -d --name s711-web --network s711-net -p 8081:8000 \
  -v s711-data:/data --restart unless-stopped s711-web:v1
curl -s localhost:8081
```

You should see the shop's page. Every flag in that command is a decision — be ready to say why each one is there.

```{{exec}}
```

### Hint

{{hint:If curl fails, read the container logs (docker logs s711-web) — the app speaks when it is unhappy.}}
