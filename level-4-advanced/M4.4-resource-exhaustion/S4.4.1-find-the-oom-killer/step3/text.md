## Step 3 — Contain, Then Cure

**Contain now:** cage the leaker so the worst case is its own death, not the machine's:

```bash
docker rm -f tenant-leak
docker run -d --name tenant-leak --memory 256m alpine:3.19 sh -c \
  'awk "BEGIN{for(i=0;i<4000000;i++){s=s \"aaaaaaaaaaaaaaaaaaaaaaaa\";}}" 2>/dev/null; sleep 1000' >/dev/null 2>&1 || \
docker run -d --name tenant-leak --memory 256m alpine:3.19 sh -c 'while true; do echo x >> /dev/null; done' >/dev/null
sleep 3
docker inspect tenant-leak --format 'OOMKilled={{.State.OOMKilled}}'
```

```{{exec}}
```

**Cure next** (the real fix): the leak is an app bug — report it with evidence:

```
tenant-leak: unbounded memory growth (docker stats trend),
killed by kernel at 256m; owner: api team; ticket: MEM-123.
```

Prove containment worked — neighbours never felt it:

```bash
docker stats --no-stream --format 'table {{.Name}}\t{{.MemUsage}}' | head -4
```

```{{exec}}
```

### Hint

{{hint:Contain (limit) buys hours; cure (app fix) buys years. Ship both, in that order, and say which is which.}}
