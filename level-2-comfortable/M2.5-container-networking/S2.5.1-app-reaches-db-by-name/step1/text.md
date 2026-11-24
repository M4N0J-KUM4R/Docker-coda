## Step 1 — Containers Have Their Own Internet

Look at the private network setup prepared for you:

```bash
docker network ls
docker network inspect s251net
```

```{{exec}}
```

In the inspect output you see a subnet (something like `172.18.0.0/16`) and one member: container `s251-web` with its own address on it. Every container joins a private network, gets a private address, and talks to its neighbours — nobody outside can see in.

Run a second container on the *same* network and knock on the web one's door by **name**:

```bash
docker run --rm --network s251net alpine:3.19 ping -c2 s251-web
```

```{{exec}}
```

It answers! Two separate containers, one network, calling each other by name.

### Hint

{{hint:ping works because the containers are on the same network s251net. Remove --network and it fails — try it.}}
