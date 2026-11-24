## Step 3 — Networks Are Walls Too

The private network is not just a phone book — it is a **wall**. Containers on *different* networks cannot see each other, even on the same machine.

Prove it. Run a client on a *new* network and try the name:

```bash
docker network create othernet
docker run --rm --network othernet alpine:3.19 ping -c1 s251-web
```

```{{exec}}
```

`bad address` — it cannot even *find* s251-web. Different wall, different name book. This is exactly how you want it: your `shop-db` should not be reachable by a stranger's container.

Tear the lab down:

```bash
docker rm -f s251-web
docker network rm s251net othernet
```

```{{exec}}
```

**The model, complete:** private network = wall + name book. Same network → reachable by name. Different network → invisible.

### Hint

{{hint:Default bridge (the one plain docker run gets) has NO name book — only custom networks and compose networks resolve names. Remember that when ping fails.}}
