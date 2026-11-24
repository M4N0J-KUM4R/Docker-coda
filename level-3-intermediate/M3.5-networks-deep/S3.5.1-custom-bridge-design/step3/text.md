## Step 3 — Publish Only What Must Be Public

The last wall is the *host* wall: published ports. Publish the api's door, keep the db's closed:

```bash
docker run -d --name frontend --network frontend-net -p 18082:80 nginx:alpine
curl -s --max-time 3 http://localhost:18082 | head -1
```

```{{exec}}
```

Check the full picture — every port, every network:

```bash
docker ps --format 'table {{.Names}}\t{{.Ports}}'
docker inspect db --format '{{json .NetworkSettings.Ports}}'
```

```{{exec}}
```

The db has no published ports — no door to the host at all. Tear the design down:

```bash
docker rm -f db api frontend
docker network rm frontend-net backend-net
```

```{{exec}}
```

**Your design vocabulary, complete:** wall (network), gatekeeper (multi-homed container), door (published port). Compose can now express all of this — see the challenge.

### Hint

{{hint:Real teams go further: internal networks (internal: true in compose) have no route to the internet at all — a wall with no windows.}}
