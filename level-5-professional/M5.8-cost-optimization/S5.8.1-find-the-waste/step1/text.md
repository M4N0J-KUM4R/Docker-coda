Measure before you clean. Two commands tell the whole story:

```bash
docker system df
docker ps -a --format 'table {{.Names}}\t{{.Status}}\t{{.Size}}'
```

`docker system df` is like `df` for Docker: images, containers, volumes, cache. The `-a` list shows containers that are NOT running — those are dead weight that still holds their writable layer.

```{{exec}}
```

### Hint

{{hint:Write down the numbers from docker system df — step 3 compares against them.}}
