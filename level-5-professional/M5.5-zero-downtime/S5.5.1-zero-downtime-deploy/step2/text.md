The fix starts here: run the new version NEXT TO the old one. Do not stop anything yet.

```bash
docker run -d --name s551-v2 --network s551-net s551-web:v2
docker ps --filter name=s551-v
```

Both containers are up. Users are still served by v1. Nothing is broken. Only now can you think about moving traffic.

```{{exec}}
```

### Hint

{{hint:This is the whole trick of zero downtime: there is always at least one healthy container serving users.}}
