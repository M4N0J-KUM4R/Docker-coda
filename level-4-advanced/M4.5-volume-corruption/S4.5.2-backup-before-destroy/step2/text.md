## Step 2 — Backup Everything You Cannot Recreate

The universal volume-backup recipe (tar out through a throwaway container):

```bash
mkdir -p /tmp/s452-backups
docker run --rm -v s452-orders:/data:ro -v /tmp/s452-backups:/backup alpine:3.19 \
  tar czf /backup/orders-$(date +%F-%H%M).tar.gz -C /data .
ls -lh /tmp/s452-backups/
```

```{{exec}}
```

**Verify the backup** — an unverified backup is a hope, not a backup:

```bash
tar tzf /tmp/s452-backups/orders-*.tar.gz
```

```{{exec}}
```

The file list shows `order-2001.txt` inside. Even better, do a full restore test (step 3). This two-step habit — backup + verify — is what separates "we have backups" from "we can restore".

### Hint

{{hint:Same recipe for any volume, any database: mount :ro, tar out. For live databases, prefer their own dump tools (pg_dump) *plus* this.}}
