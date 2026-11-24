Deploy from the digest, the way a CI server would:

```bash
source /tmp/s572-app/deploy.env
docker run -d --name s572-app "$IMAGE"
docker inspect -f '{{.Image}}' s572-app | cut -c8-75
docker logs s572-app
```

The app runs. Production now runs the exact bytes that passed your tests — even if someone pushes a new `:v1` tag tomorrow, you are untouched.

```{{exec}}
```

### Hint

{{hint:This is "supply chain safety" in one habit: never deploy a name you can push over; deploy a fingerprint.}}
