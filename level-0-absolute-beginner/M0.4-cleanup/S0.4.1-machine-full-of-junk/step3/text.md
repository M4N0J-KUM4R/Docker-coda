# Step 3 — Remove Unwanted Images

Now we clean up images. Your team lead said to keep `nginx:alpine` and `python:3.11-slim`.
Everything else goes.

## Try removing one image

```bash
docker rmi hello-world
```{{exec}}

You should see Docker delete the image and reclaim disk space:

```
Untagged: hello-world:latest
Untagged: hello-world@sha256:...
Deleted: sha256:...
```

## Remove the rest

Remove each unwanted image by name:

```bash
docker rmi alpine:3.19 redis:alpine busybox:latest junk:old-experiment
```{{exec}}

You might see an error like:

```
Error response from daemon: conflict: unable to delete ... (cannot be forced) - image has dependent child images
```

That happens if one image is a base for another. For example, `junk:old-experiment` is built
`FROM alpine:3.19`. Docker won't let you delete `alpine:3.19` while `junk:old-experiment` still uses
it.

The fix: delete `junk:old-experiment` first, then `alpine:3.19`. Try the command again in that
order.

## Verify

```bash
docker images
```{{exec}}

You should see exactly two images:

```
REPOSITORY        TAG       IMAGE ID       CREATED         SIZE
nginx             alpine    ...             ...             ...
python            3.11-slim ...             ...             ...
```

## When only the two required images remain

Click "Next" to do a final deep clean.

---

## Hints

### Hint 1

`docker rmi <image>` removes an image. You can list multiple at once.

### Hint 2

If you get "image has dependent child images", delete the dependent image first.
`junk:old-experiment` depends on `alpine:3.19` — delete junk first.

### Hint 3

To force-remove an image (even if it has dependencies or running containers), use
`docker rmi -f <image>`. This is risky — only use it when you understand the consequences.

### Hint 4

The order to avoid the dependency error:

```
docker rmi junk:old-experiment
docker rmi alpine:3.19 redis:alpine busybox:latest hello-world
docker images
```
