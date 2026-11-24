## Step 2 — Confirm It's *This* Container (Control Test)

Correlation is not guilt. Move the hog aside and measure again — the classic control test:

```bash
docker stop hog
time docker exec site-api sh -c 'echo x > /dev/null'
docker stats --no-stream --format 'table {{.Name}}\t{{.CPUPerc}}' | head -4
```

```{{exec}}
```

Snappy again. Start it back and feel it degrade:

```bash
docker start hog
time docker exec site-api sh -c 'echo x > /dev/null'
```

```{{exec}}
```

Slow only *while* the hog runs. That is a causal chain with numbers on both sides — the evidence standard an incident report needs.

### Hint

{{hint:stop/start, not rm — the point is to compare with everything else unchanged.}}
