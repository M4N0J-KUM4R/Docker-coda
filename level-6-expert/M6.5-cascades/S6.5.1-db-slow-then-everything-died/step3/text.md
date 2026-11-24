Fix both amplifiers. First give the db a fair CPU share, then teach the apis to BACK OFF:

```bash
docker rm -f s651-db
docker run -d --name s651-db --cpus 0.5 -v /tmp/s651:/host busybox:latest sh -c 'sh /host/db.sh'
# the fix in the api script: wait longer after each failure (exponential backoff)
sed -i 's/retrying IMMEDIATELY/retrying after backoff \&\& sleep 5/' /tmp/s651/api.sh
cd /tmp/s651 && docker build -q -t s651-api . >/dev/null
docker rm -f s651-api1 s651-api2
docker run -d --name s651-api1 s651-api sh /api.sh api1
docker run -d --name s651-api2 s651-api sh /api.sh api2
sleep 8
docker logs --tail 3 s651-api1 && docker logs --tail 3 s651-api2
```

The db gets CPU room to breathe; the apis stop piling on. The cascade unwinds — slow db stays slow, but nothing else dies.

```{{exec}}
```

### Hint

{{hint:Backoff + limits is the standard cure for cascades: slow down the attackers (your own clients), feed the victim.}}
