Secure. Two habits from Level 5: a read-only file system (with a small tmpfs for /tmp) and no secrets in the environment:

```bash
docker rm -f s711-web
docker run -d --name s711-web --network s711-net -p 8081:8000 \
  -v s711-data:/data --restart unless-stopped \
  --health-cmd 'wget -q -O /dev/null http://localhost:8000 || exit 1' --health-interval 5s \
  --log-opt max-size=10m --log-opt max-file=3 \
  --read-only --tmpfs /tmp --tmpfs /var/cache/nginx \
  s711-web:v1
sleep 7
docker inspect -f 'ro={{.HostConfig.ReadonlyRootfs}} healthy={{.State.Health.Status}}' s711-web
curl -s localhost:8081
```

If an attacker gets in, they cannot write anywhere that matters. And `docker inspect` env shows no password — because there is none to find.

```{{exec}}
```

### Hint

{{hint:Read-only containers break loudly, not silently — if the app fails now, it is telling you where it writes. Give that path a tmpfs.}}
