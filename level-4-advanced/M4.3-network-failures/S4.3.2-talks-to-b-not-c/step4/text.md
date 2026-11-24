## Step 4 — Close It and Keep the Map

Tidy up, and add the "map loop" to your toolkit:

```bash
docker rm -f ct-a ct-b ct-c
docker network rm net-x net-y
```

```{{exec}}
```

Your one-liner for the next ticket of this shape:

```bash
for n in $(docker network ls --format '{{.Name}}' | grep -v bridge); do
  docker network inspect $n --format '{{.Name}}: {{range .Containers}}{{.Name}} {{end}}'
done
```

```{{exec}}
```

**The lesson of this incident:** "same machine" was never the relevant fact — *same network* is. Containers are isolated by default; every allowed path is a design decision someone made (or forgot to make).

### Hint

{{hint:Compose users: the same map lives in docker compose ps and docker network inspect <project>_default — service names are the names.}}
