## Step 3 — Evidence Trick 3: The Third Classic (Entrypoint Typo)

The third cause is crueler: a typo in ENTRYPOINT, so the app never even starts:

```bash
docker run --name crasher3 crash-c 2>&1; docker inspect crasher3 --format 'exit: {{.State.ExitCode}}'
docker logs crasher3 2>&1
```

```{{exec}}
```

`exec: "/usr/bin/servr": stat ... no such file` — exit 127 (command not found). The typo is *in the image*; your evidence: `docker inspect crash-c --format '{{json .Config.Entrypoint}}'`.

Fix the recipe and rebuild:

```bash
sed 's/servr/server/' /tmp/s412/Dockerfile.c > /tmp/s412/Dockerfile.c2 2>/dev/null
cat > /tmp/s412/Dockerfile.c <<'EOF'
FROM alpine:3.19
ENTRYPOINT ["/bin/sh", "-c", "echo server up; sleep 300"]
EOF
docker build -t crash-c /tmp/s412 -f /tmp/s412/Dockerfile.c >/dev/null 2>&1
docker run -d --name fixed crash-c && sleep 1 && docker ps --filter name=fixed --format '{{.Status}}'
```

```{{exec}}
```

`Up` — the container *stays*.

### Hint

{{hint:127 = command not found. When you see it, suspect ENTRYPOINT/CMD spelling before anything else.}}
