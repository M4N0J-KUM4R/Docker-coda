## Step 4 — Leave the Machine Safer Than You Found It

**1. No uncaged containers, ever again.** Find the offenders machine-wide:

```bash
for c in $(docker ps -q); do
  m=$(docker inspect $c --format '{{.HostConfig.Memory}}')
  [ "$m" = "0" ] && docker inspect $c --format 'UNCAGED: {{.Name}}'
done; true
```

```{{exec}}
```

**2. Alert on the signature.** A cron/CI check that greps `dmesg` for new `Killed process` lines and pages someone.

Close the lab:

```bash
docker rm -f tenant-api tenant-web tenant-leak
```

```{{exec}}
```

**The arc you just ran:** find the eater → read the verdict → contain → cure → prevent.

### Hint

{{hint:Prevention is the part people skip. One afternoon of 'no uncaged containers' policy prevents the next midnight page.}}
