## Step 1 — Two Worlds, One Folder

Bind-mount the "teammate's" folder into a container running as uid 1000 and try to use it:

```bash
docker run --rm -v /tmp/s422-share:/work --user 1000 alpine:3.19 sh -c 'ls -ln /work; echo new > /work/app.txt'
```

```{{exec}}
```

`ls` shows uid `1001` files; the write fails with `Permission denied`. Nothing is "broken" — the host folder belongs to 1001, the container process is 1000, and Linux says no.

Now the *opposite* surprise. Run as root (many lazy images do) and let it write:

```bash
docker run --rm -v /tmp/s422-share:/work alpine:3.19 sh -c 'echo rootie > /work/rootfile.txt'
ls -ln /tmp/s422-share
```

```{{exec}}
```

The new file on your host is owned by **uid 0 (root)**. Your host account cannot delete or edit it without sudo. Both directions hurt: container user too weak, or container user too strong.

### Hint

{{hint:Bind mounts share the *real* host permissions — no translation. That is the feature and the pain.}}
