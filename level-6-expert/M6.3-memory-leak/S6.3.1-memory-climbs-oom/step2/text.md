Prove it is a trend, not noise. Sample five times, one line per sample, and watch it only go up:

```bash
for i in 1 2 3 4 5; do
  docker stats --no-stream --format '{{.Name}} mem={{.MemUsage}}' s631-worker
  sleep 20
done
```

Five increases in a row is a leak. A memory graph that looks like a staircase ends in an OOM — the only question is which night. Also look WHO holds the memory: `docker top s631-worker` shows the process inside the container.

```{{exec}}
```

### Hint

{{hint:docker top answers "which process", docker stats answers "how much". Together they name the suspect.}}
