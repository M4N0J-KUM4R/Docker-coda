## Step 2 — Build the Cage

Stop the runaway and rerun it **with limits**:

```bash
docker rm -f hungry
docker run -d --name caged --memory 256m --cpus 0.5 alpine:3.19 sh -c \
  'awk "BEGIN{while(1){for(i=0;i<100000;i++)a[i]=\"x\"*1000;}}" 2>/dev/null || while true; do :; done'
```

```{{exec}}
```

Read the flags simply: `--memory 256m` = "you may never hold more than 256 MB"; `--cpus 0.5` = "you may use half a CPU core".

Watch what the cage does:

```bash
sleep 5
docker stats --no-stream caged
docker inspect caged --format 'OOMKilled={{.State.OOMKilled}} Status={{.State.Status}}'
```

```{{exec}}
```

The container got **killed by the kernel** (`OOMKilled=true`) the moment it touched the ceiling. Harsh — and exactly what you asked for: one bad tenant, evicted; neighbours never noticed.

### Hint

{{hint:OOM = Out Of Memory. The kernel's kill is instant and non-negotiable — the app gets no polite shutdown.}}
