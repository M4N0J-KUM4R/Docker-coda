Baseline first. Ping from the API container to the cache container and read the numbers:

```bash
docker exec s621-api ping -c 10 s621-cache | tail -3
```

Note the `avg` round trip (on a quiet machine, often a fraction of a millisecond). This number is your "before". Without it, you could never prove anything was ever slow — or that your fix worked.

```{{exec}}
```

### Hint

{{hint:Always save a baseline number somewhere (ticket, runbook). "It felt slow" never wins an argument with an SRE.}}
