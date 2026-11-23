## Step 2 — Meet the Digest

Every pushed image gets a fingerprint from the registry: its **digest**. It looks like `sha256:abc123...` and describes the exact files — change one byte and the digest changes.

Look at yours:

```bash
docker image inspect alpine:3.19 --format '{{index .RepoDigests 0}}'
```

```{{exec}}
```

Save that line. Unlike a tag, a digest **cannot** point to different files tomorrow. It is the image, mathematically.

### Hint

{{hint:RepoDigests is a list because one image can be known by several registries. index ... 0 takes the first.}}
