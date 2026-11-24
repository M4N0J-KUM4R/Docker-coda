## Step 2 — Push: Rename, Then Ship

Registries are addressed *in the image name* — you learned the pattern in Level 1. Tag an image for your warehouse and push:

```bash
docker tag alpine:3.19 localhost:5000/myteam/alpine:3.19
docker push localhost:5000/myteam/alpine:3.19
```

```{{exec}}
```

Read the output: Docker pushed each layer, saying which ones the warehouse already had (`layer exists`). Now ask the warehouse again:

```bash
curl -s http://127.0.0.1:5000/v2/_catalog
curl -s http://127.0.0.1:5000/v2/myteam/alpine/tags/list
```

```{{exec}}
```

Your image, in *your* registry, tagged `3.19` — pinned like a professional.

### Hint

{{hint:localhost:5000/... in the name is the registry address, myteam/alpine the shelf, :3.19 the tag. Same address grammar as Docker Hub.}}
