Read the evidence. The web container's own words:

```bash
docker compose -p s642 -f /tmp/s642/docker-compose.yml down >/dev/null 2>&1
docker compose -p s642 -f /tmp/s642/docker-compose.yml up -d
sleep 2
docker compose -p s642 -f /tmp/s642/docker-compose.yml logs web
cat /tmp/s642/docker-compose.yml
```

The web log says `DB NOT READY`. The compose file says `depends_on: db` — but read it carefully: that only means "start db FIRST", not "start web AFTER db is READY". Postgres needs a few seconds to accept connections. When web wins the race, it dies. When it loses, everything looks fine.

```{{exec}}
```

### Hint

{{hint:depends_on answers "who starts first". It says nothing about ready. Ready is a health check's job.}}
