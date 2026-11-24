## Step 1 — Inventory: Know Exactly What Would Die

Before any destructive command, list its victims. What would `docker volume prune` delete? (All volumes *not used by any container*.) Simulate the list:

```bash
docker volume ls --format '{{.Name}}\t{{.Driver}}'
docker ps -a --filter volume=s452-orders --format '{{.Names}}'
```

```{{exec}}
```

`s452-orders` is not used by any container right now — so prune would kill it. **"Unused" means "no container holds it right now", not "worthless".** A stopped database's volume is unused. A nightly batch's volume is unused *between runs*. This is how prune eats production data.

Label-aware inventory (labels are how teams mark intent):

```bash
docker volume inspect s452-orders --format '{{json .Labels}}'
```

```{{exec}}
```

### Hint

{{hint:The ritual: inventory first, with your own eyes, every time. 'I ran prune and it deleted...' is a preventable sentence.}}
