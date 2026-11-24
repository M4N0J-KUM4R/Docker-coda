## Step 1 — Bind Mount: A Window Into Your Files

A bind mount shows a *host folder* inside the container. Write from the container, watch it land on the host instantly:

```bash
docker run --rm -v /tmp/s361-bind:/data alpine:3.19 sh -c 'echo "written by container" > /data/from-container.txt'
cat /tmp/s361-bind/from-container.txt
```

```{{exec}}
```

Same file, same place — the container just saw your folder through a window. That instant visibility is the superpower: edit code on the host, the container sees it immediately. This is *the* development loop (and why `:ro` read-only exists for safety).

Now the weakness — where the file *really* is:

```bash
ls -ln /tmp/s361-bind
```

```{{exec}}
```

A host path in every sense: your machine's layout, your machine's users, your machine's backups (or lack of them).

### Hint

{{hint:Bind = "this exact host folder". Absolute path on the left is the giveaway.}}
