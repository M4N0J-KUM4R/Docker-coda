## Step 1 — First Stop: `docker compose config`

Never debug a compose file by staring at it. Ask compose to *parse and explain* it:

```bash
cd /tmp/s461
docker compose config 2>&1 | head -20
```

```{{exec}}
```

The parse may pass (YAML is valid) — that itself is information: the bugs are *semantic*, not syntax. Try the up anyway to collect the real failures:

```bash
docker compose up -d 2>&1 | tail -6
```

```{{exec}}
```

Error 1 appears: `port is already allocated` — the squatter from setup holds 8085. Two fixes exist: change *your* port, or stop the squatter. In this incident, the squatter is another team's container — **you do not get to kill it.** Fix yours:

```bash
sed -i 's/8085:80/8086:80/' compose.yaml
docker compose config 2>&1 | grep -A1 ports | head -4
```

```{{exec}}
```

### Hint

{{hint:'Port already allocated' is never a compose bug — it is a host-port collision. `docker ps --format '{{.Names}}\t{{.Ports}}'` shows who owns every port.}}
