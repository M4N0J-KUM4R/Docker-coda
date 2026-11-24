## Step 3 — Rebuild Clean and Restore

Retire the damaged volume (keep it as evidence, renamed):

```bash
docker volume rm s451-data 2>/dev/null || docker run --rm -v s451-data:/d alpine:3.19 sh -c 'echo keep-as-evidence'
```

```{{exec}}
```

(If it refuses, something still uses it — find it with the step-1 command. If it is just evidence, renaming = recreating fresh and copying the old data aside, which you already did.)

Rebuild the app's data volume from the rescue:

```bash
docker volume create s451-data
docker run --rm -v s451-rescue:/r:ro -v s451-data:/data alpine:3.19 \
  sh -c 'cp -r /r/customers /data/ && chown -R 1000:1000 /data'
docker run --rm --user 1000 -v s451-data:/data:ro alpine:3.19 cat /data/customers/order-1002.txt
```

```{{exec}}
```

Service restored (with one order lost — the postmortem owns that number).

### Hint

{{hint:chown at restore time (S4.2!) so the app's uid can use its own data from the first boot.}}
