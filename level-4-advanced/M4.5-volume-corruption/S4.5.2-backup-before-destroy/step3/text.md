## Step 3 — Rehearse the Restore (Before You Need It)

Prove the archive actually restores. Spin up a fresh volume from the backup:

```bash
docker volume create s452-restore-test
docker run --rm -v /tmp/s452-backups:/backup:ro -v s452-restore-test:/data alpine:3.19 \
  sh -c 'cd /data && tar xzf /backup/orders-*.tar.gz'
docker run --rm -v s452-restore-test:/data:ro alpine:3.19 cat /data/order-2001.txt
```

```{{exec}}
```

`order 2001, $99` — the round trip works: data → tar → volume → data, byte for byte. Retire the test volume:

```bash
docker volume rm s452-restore-test
```

```{{exec}}
```

Now, and only now, is destruction *safe*. Say what you verified: inventory seen, backup taken, file list checked, restore rehearsed. Four green checks.

### Hint

{{hint:Teams that rehearse restores fear prune. Teams that don't, should.}}
