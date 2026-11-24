Now deploy with the gate: start the new container, wait until it is healthy, and only then move traffic.

```bash
docker rm -f s552-cand 2>/dev/null
docker run -d --name s552-cand --network s552-net s552-web:good
until [ "$(docker inspect -f '{{.State.Health.Status}}' s552-cand)" = "healthy" ]; do sleep 1; done
echo "gate open — new container is healthy, safe to switch traffic"
docker ps --filter health=healthy
```

The `until` loop IS the health gate. Real pipelines use the same idea with better tooling: wait for healthy, switch, then remove the old container.

```{{exec}}
```

### Hint

{{hint:Never trust "it started". Trust "it says healthy". That one habit prevents most bad deploys.}}
