## Step 1 — Meet the Registry (It Is Just a Container!)

Ask your new warehouse what it holds:

```bash
curl -s http://127.0.0.1:5000/v2/_catalog
```

```{{exec}}
```

`{"repositories":[]}` — an empty warehouse, running on your machine as container `registry` (the official `registry:2` image). Every registry — Docker Hub, ghcr.io, your company's — speaks this same protocol (`/v2/...`), which is why `docker push`/`pull` work the same everywhere.

Look inside the registry container itself:

```bash
docker inspect registry --format '{{json .Mounts}}'
```

```{{exec}}
```

It stores images in a volume (`/var/lib/registry`) — you already know exactly why: registry data must survive container replacement.

### Hint

{{hint:An image registry is boring infrastructure: a web server that stores layer blobs and answers /v2 API calls. You have just demystified it.}}
