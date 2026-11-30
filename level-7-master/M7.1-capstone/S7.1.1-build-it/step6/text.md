Break it and recover — the final exam for your design. Kill the container mid-flight, exactly like a
host crash would:

```bash
docker kill s711-web
docker ps --filter name=s711-web   # nothing. The site is down.
```

Now recover. Everything you need is the IMAGE plus the VOLUME — no laptops, no backups:

```bash
docker rm s711-web
docker run -d --name s711-web --network s711-net -p 8081:8000 \
  -v s711-data:/data --restart unless-stopped \
  --health-cmd 'wget -q -O /dev/null http://localhost:8000 || exit 1' --health-interval 5s \
  --log-opt max-size=10m --log-opt max-file=3 \
  --read-only --tmpfs /tmp \
  s711-web:v1
sleep 7
curl -s localhost:8081
```

The site is back, with its data. Recovery was two commands because the design kept state OUT of the
container. (If you deployed with Docker Compose, this is just `docker-compose up -d` — same
recovery, one file.)

Then write /tmp/s711-app/DECISIONS.md: one line per choice, why you made it, what it protects
against. Every step of this scenario is a line: v1 tag, own network, named volume, restart policy,
health check, log limits, read-only.

Use the **Editor** tab, or start the file in the terminal and add your lines (paste, then edit each
line to say _why_):

```bash
cat > /tmp/s711-app/DECISIONS.md <<'EOF'
v1 tag: (why — what it protects against)
own network:
named volume:
restart policy:
health check:
log limits:
read-only:
EOF
cat /tmp/s711-app/DECISIONS.md
```{{exec}}

### Hint

> **Hint:** Docker does not auto-restart a container you killed by hand (kill and stop count as
> manual stops). But a real crash DOES trigger the restart policy — and even without it, image +
> volume = full recovery in seconds.
