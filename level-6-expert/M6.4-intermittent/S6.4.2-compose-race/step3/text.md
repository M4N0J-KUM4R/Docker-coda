Fix the race properly: teach compose what "db is ready" means, and make web wait for it.

```bash
cat > /tmp/s642/docker-compose.yml <<'INNEREOF'
services:
  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_PASSWORD: placeholder-not-a-secret
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres"]
      interval: 2s
      timeout: 1s
      retries: 15

  web:
    image: busybox:latest
    command: sh -c 'echo connecting...; nc -z db 5432 && echo DB READY || { echo DB NOT READY; exit 1; }; sleep 3600'
    depends_on:
      db:
        condition: service_healthy
INNEREOF
for i in 1 2 3; do
  docker compose -p s642 -f /tmp/s642/docker-compose.yml down >/dev/null 2>&1
  docker compose -p s642 -f /tmp/s642/docker-compose.yml up -d >/dev/null 2>&1
  sleep 4
  docker ps -a --filter name=s642-web --format 'run '"$i"': web {{.Status}}'
done
```

Three runs, three healthy stacks. The ghost is dead — not by luck, by a `condition: service_healthy`.

```{{exec}}
```

### Hint

{{hint:This exact fix pattern (healthcheck + condition) works for every "wait for the dependency" problem in every stack.}}
