## Step 1 — See the Theft

Measure who burns the CPU:

```bash
docker stats --no-stream --format 'table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}' | sort -k2 -rh | head -5
```

```{{exec}}
```

`hog` sits near 100% of a core while the victims wait in line. On a 2-core machine that is half the server stolen by one container.

Feel the starvation yourself — time a trivial command inside a *victim*:

```bash
time docker exec site-api sh -c 'echo x > /dev/null'
```

```{{exec}}
```

Slow, right? Same command again after we fix the hog — remember the number.

### Hint

{{hint:CPUPerc counts a full core as 100%. 200% = two whole cores. Sort by it and the hog names itself.}}
