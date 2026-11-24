## Step 1 — Line Up the Suspects

Rank every container by memory use:

```bash
docker stats --no-stream --format 'table {{.Name}}\t{{.MemUsage}}\t{{.MemPerc}}' | sort -k3 -rh | head -5
```

```{{exec}}
```

One name towers: `tenant-leak`. Note what the numbers also say — the two caged tenants sit at their limits; the leaker has no ceiling at all.

Corroborate with a second source (never trust one witness):

```bash
docker inspect tenant-leak --format '{{.HostConfig.Memory}}'
free -m | head -2
```

```{{exec}}
```

`Memory=0` — uncaged, confirmed. Suspect identified with two independent tools.

### Hint

{{hint:sort -k3 -rh sorts by the MEM % column, biggest first. One line of shell turns stats into a leaderboard.}}
