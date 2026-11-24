## Step 3 — The Wrong Fixes (Know Them, Refuse Them)

The quick fixes you will be tempted by — and why each is a trap:

**Trap 1: `chmod 777`.** "Make it work now":

```bash
docker run --rm -v s421-data:/data alpine:3.19 chmod -R 777 /data/store
```

```{{exec}}
```

It works — and now *any* user in the container (and any attacker who lands there) can write. A footnote in the postmortem forever.

**Trap 2: run as root.** Drop `--user 1000`, everything writable — and the container escape (S3.4) is now root.

The professional order of fixes: (1) chown to the app's uid, (2) fix the Dockerfile so fresh deploys are born correct, (3) only then consider flags like `--userns-remap` (Docker maps container users to harmless host users). Clean up:

```bash
docker volume rm s421-data
```

```{{exec}}
```

### Hint

{{hint:If you must chmod, give the *group* write (775) and share a group — never world-writable.}}
