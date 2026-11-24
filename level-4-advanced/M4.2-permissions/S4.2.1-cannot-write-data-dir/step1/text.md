## Step 1 — Reproduce the Denial

Run the app as uid 1000 (like all well-built images) against the prepared volume:

```bash
docker run --rm --user 1000 -v s421-data:/data alpine:3.19 sh -c 'echo save > /data/store/order.txt'
```

```{{exec}}
```

`Permission denied`. The app is fine; the *door* is fine; the room inside belongs to someone else.

Now *look* at the crime scene — ownership and permissions of the folder:

```bash
docker run --rm -v s421-data:/data alpine:3.19 ls -ln /data
```

```{{exec}}
```

`drwxr-xr-x 0 0 store` — owner uid `0` (root), and only the owner may write. Your app is uid `1000`. Read it as a sentence: "only root may write here; you are not root."

### Hint

{{hint:ls -n shows numeric uids (no name lookup). In containers, numbers are the truth — names differ between images.}}
