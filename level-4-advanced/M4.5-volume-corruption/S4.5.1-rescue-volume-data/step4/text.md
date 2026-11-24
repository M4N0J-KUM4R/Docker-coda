## Step 4 — Close: Never Again By Hand

The cause was a deploy script with write access to a data volume. Prevent it:

1. **Least privilege for volumes:** app containers get the data volume; deploy scripts get nothing (or read-only).
2. **Backups:** you had *no* backup of order-1001 — the real loss. A nightly backup volume/copy makes tomorrow's incident a yawn.
3. **Postmortem line:** "deploy script wrote to data volume; data lost: order-1001; fix: read-only mounts for deploy tooling + nightly backup."

Practice the backup habit right now — one command you will reuse forever:

```bash
docker run --rm -v s451-data:/data:ro -v s451-backup:/backup alpine:3.19 \
  tar czf /backup/data-$(date +%F).tar.gz -C /data .
docker run --rm -v s451-backup:/b alpine:3.19 ls -lh /b
```

```{{exec}}
```

Clean the lab:

```bash
docker volume rm s451-data s451-rescue s451-backup
```

```{{exec}}
```

**The triage card:** freeze → ro-inspect → rescue out → rebuild → restore → backup → prevent.

### Hint

{{hint:That tar one-liner is the standard 'backup a volume' recipe — mount data read-only, mount destination, tar. Works on every server.}}
