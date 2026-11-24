## Step 1 — Two Networks, Two Walls

Create the two networks (a *bridge* is just Docker's name for a virtual switch the containers plug into):

```bash
docker network create frontend-net
docker network create backend-net
docker network ls
```

```{{exec}}
```

Nothing is attached yet. Two walls, no doors.

Place a "database" container on the **private** network only:

```bash
docker run -d --name db --network backend-net alpine:3.19 sleep 1000
```

```{{exec}}
```

And prove the wall works — try the db's name from a container on the *other* wall:

```bash
docker run --rm --network frontend-net alpine:3.19 ping -c1 db
```

```{{exec}}
```

`bad address` — different network, no shared name book, no path. That is a wall you built on purpose.

### Hint

{{hint:frontend/backend are just names. The design idea is what matters: things that must not talk, never share a network.}}
