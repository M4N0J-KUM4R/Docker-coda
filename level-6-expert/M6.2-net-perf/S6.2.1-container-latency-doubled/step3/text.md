The fix: give the neighbour a leash — a CPU limit — and measure again:

```bash
docker rm -f s621-neighbour
docker run -d --name s621-neighbour --cpus 0.25 busybox:latest sh -c 'while :; do :; done'
sleep 3
docker exec s621-api ping -c 10 s621-cache | tail -3
```

The neighbour still runs (batch jobs are allowed to exist!) but its appetite is capped, and your pings return to the baseline. Latency fixed without stopping anyone's work.

```{{exec}}
```

### Hint

{{hint:--cpus 0.25 means "at most a quarter of one CPU core". Workloads share; the kernel enforces.}}
