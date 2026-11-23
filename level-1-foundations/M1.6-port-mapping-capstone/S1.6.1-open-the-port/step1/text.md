## Step 1 — The Locked Website

Start the web server the plain way:

```bash
docker run -d --name weblocked nginx:alpine
```

```{{exec}}
```

Check it — Docker says it is running:

```bash
docker ps
```

```{{exec}}
```

Now try to reach it from this machine:

```bash
curl -s http://localhost:80
```

```{{exec}}
```

Nothing (or "connection refused"). The server is fine — try it from *inside* the container:

```bash
docker exec weblocked curl -s http://localhost:80
```

```{{exec}}
```

The page is there! **The problem:** containers live in their own little network. Port 80 is open *inside* the container's world. Your machine has no door leading to it.

### Hint

{{hint:If curl is missing inside the container, this proves the same point differently: the container is a separate small world with its own tools and its own network.}}
