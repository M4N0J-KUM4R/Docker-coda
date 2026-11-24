## Step 2 — The Gatekeeper: One Container, Two Networks

The API needs both worlds: it serves the frontend and queries the database. Attach it to *both* networks:

```bash
docker run -d --name api --network backend-net alpine:3.19 sleep 1000
docker network connect frontend-net api
docker network inspect frontend-net --format '{{range .Containers}}{{.Name}} {{end}}'
```

```{{exec}}
```

Now verify both directions:

```bash
# api can reach the db (same wall: backend)
docker exec api ping -c1 db
# a stranger on frontend still cannot reach the db
docker run --rm --network frontend-net alpine:3.19 ping -c1 db
```

```{{exec}}
```

First ping answers, second fails. **You just implemented a DMZ** — the api is the only door between the public wall and the private wall. Every serious deployment is shaped like this.

### Hint

{{hint:docker network connect attaches a *running* container to another network without restarting it. Detach with docker network disconnect.}}
