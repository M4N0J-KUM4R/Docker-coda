## Step 1 — Cause 1: Wrong Network (The Default Suspect)

Try the connection the way the app would:

```bash
docker exec web-1 ping -c1 -W2 db-1
```

```{{exec}}
```

`bad address` — the name does not even resolve. Check the *networks*, not the containers:

```bash
docker inspect web-1 --format '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}'
docker inspect db-1  --format '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}'
```

```{{exec}}
```

Different networks. In simple words: **containers can only talk through networks they share.** The web app is on `shop-frontend`, the database on the default bridge — no shared wall, no path. Fix:

```bash
docker network create shop-backend
docker network connect shop-backend db-1
docker network connect shop-backend web-1
docker exec web-1 ping -c1 -W2 db-1
```

```{{exec}}
```

First cause found and fixed in one minute. Keep the flow — three more causes to audit.

### Hint

{{hint:'bad address' = name not found = network/DNS problem. 'connection refused' = found the host, nobody listening. Different words, different causes.}}
