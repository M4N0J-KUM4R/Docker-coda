Recreate the flake. Run the stack a few times and keep score:

```bash
for i in 1 2 3; do
  docker compose -p s642 -f /tmp/s642/docker-compose.yml down >/dev/null 2>&1
  docker compose -p s642 -f /tmp/s642/docker-compose.yml up -d >/dev/null 2>&1
  sleep 3
  docker ps -a --filter name=s642-web --format 'run '"$i"': web {{.Status}}'
done
```

Some runs: web exited. Some runs: web fine. Same commands, different results — a race, reproduced.

```{{exec}}
```

### Hint

{{hint:"Same commands, different results" is the definition of a timing bug. The cause is a clock, not a ghost.}}
