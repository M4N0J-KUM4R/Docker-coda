## Step 3 — Logs Are Also a Disk Problem

Docker keeps every stdout line in a file on the host — forever, by default. A chatty app can fill the disk. Check the default policy:

```bash
docker inspect logs-good2 --format '{{json .HostConfig.LogConfig}}'
```

```{{exec}}
```

`"type": "json-file"` with no size cap. On a real server you cap it in the daemon config or per container:

```bash
docker rm -f logs-good2
docker run -d --name logs-capped --log-opt max-size=10m --log-opt max-file=3 alpine:3.19 sh -c \
  'while true; do echo "line"; sleep 1; done'
docker inspect logs-capped --format '{{json .HostConfig.LogConfig}}'
```

```{{exec}}
```

Now logs rotate: 3 files × 10 MB, no runaway disk. Clean up:

```bash
docker rm -f logs-good logs-bad logs-capped 2>/dev/null
```

```{{exec}}
```

### Hint

{{hint:docker system df shows how much space Docker uses overall — logs included. Run it on any long-lived machine.}}
