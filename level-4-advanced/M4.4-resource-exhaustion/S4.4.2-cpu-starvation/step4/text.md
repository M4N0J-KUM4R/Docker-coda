## Step 4 — Prevent the Next One

Machine-wide audit (like S4.4.1, but for CPU):

```bash
for c in $(docker ps -q); do
  n=$(docker inspect $c --format '{{.HostConfig.NanoCpus}}')
  [ "$n" = "0" ] && docker inspect $c --format 'UNCAGED (CPU): {{.Name}}'
done; true
```

```{{exec}}
```

Make "every container ships with memory + cpu limits" a review rule, and keep a standing alert on CPU% > 90 for N minutes (the starvation signature).

Close the lab:

```bash
docker rm -f hog site-api site-worker
```

```{{exec}}
```

**The arc:** measure → control test → fair-share cap → policy. "Everything is slow" is no longer a mystery; it is a sorted table and one flag.

### Hint

{{hint:Batch vs latency workloads deserve different cages: hard caps for latency-critical services, cpu-shares for background crunchers.}}
