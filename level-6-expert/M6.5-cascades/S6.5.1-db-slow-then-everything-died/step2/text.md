Now find the amplifier — the thing that turned "slow" into "dead". Count what the apis are actually doing to the db:

```bash
docker logs s651-api1 | grep -c "IMMEDIATELY" || echo "api1: retries without waiting"
docker stats --no-stream --format '{{.Name}} cpu={{.CPUPerc}}'
```

The apis retry instantly, forever. Each retry is more load on the slow db, making it slower, causing more retries: a feedback loop. Meanwhile the db has NO cpu limit, so it fights the apis for the same cores. One slow db + two amplifiers = three dead services.

```{{exec}}
```

### Hint

{{hint:Retries without waiting are not resilience. They are a distributed denial-of-service attack — on your own database.}}
