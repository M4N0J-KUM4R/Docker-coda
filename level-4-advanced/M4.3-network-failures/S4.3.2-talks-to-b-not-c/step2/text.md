## Step 2 — Map the Networks (Stop Guessing, Start Listing)

Ask Docker for the *actual* membership of every network:

```bash
docker network inspect net-x --format 'net-x: {{range .Containers}}{{.Name}} {{end}}'
docker network inspect net-y --format 'net-y: {{range .Containers}}{{.Name}} {{end}}'
```

```{{exec}}
```

The map explains everything: **A and B share net-x; C lives on net-y.** A can talk to B (shared wall), cannot talk to C (no shared wall — the name is not even in A's name book). Nothing is "broken"; the design is just asymmetric.

The professional view — one command, all relationships:

```bash
for n in $(docker network ls --format '{{.Name}}' | grep -v bridge); do
  docker network inspect $n --format '{{.Name}}: {{range .Containers}}{{.Name}} {{end}}'
done
```

```{{exec}}
```

This loop is your incident map: paste it in the channel and the argument ends.

### Hint

{{hint:grep -v bridge skips the default network's noise — you designed the others.}}
