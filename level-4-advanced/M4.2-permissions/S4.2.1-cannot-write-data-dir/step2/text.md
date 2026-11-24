## Step 2 — Fix at the Source: Give the Folder to the App

The right fix: the folder must belong to the app's uid. One privileged command, then verify:

```bash
docker run --rm -v s421-data:/data alpine:3.19 chown -R 1000:1000 /data/store
docker run --rm --user 1000 -v s421-data:/data alpine:3.19 sh -c 'echo save > /data/store/order.txt && cat /data/store/order.txt'
```

```{{exec}}
```

Writes now. In a real project the same fix goes in the **Dockerfile** (runs as root during build, before `USER`):

```
RUN mkdir -p /data && chown -R 1000:1000 /data
USER 1000
```

— so every fresh container starts correct. For named volumes, Docker also copies ownership on first use, which is why fresh volumes usually "just work" and *reused* ones break after image changes.

### Hint

{{hint:chmod changes the locks; chown changes who holds the keys. Nine times out of ten in containers you want chown.}}
