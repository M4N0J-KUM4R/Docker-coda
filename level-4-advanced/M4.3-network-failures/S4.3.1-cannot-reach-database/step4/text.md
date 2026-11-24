## Step 4 — The Checklist, Distilled

Write it into your runbook (this *is* the runbook):

```
APP CANNOT REACH DB — CHECK IN ORDER
1. SHARED NETWORK?  docker inspect both, compare Networks.       (fix: network connect)
2. RIGHT PORT?      nc -z db-host 5432 from the same network.    (fix: app config)
3. AUTH OK?         try a real login (psql/mysql client).        (fix: secrets/env)
4. READY?           healthcheck + retry; 'Up' != 'ready'.        (fix: depends_on: healthy)
5. DNS OK?          'bad address' = name book problem = step 1 again.
```

Close the incident:

```bash
docker rm -f web-1 db-1
docker network rm shop-frontend shop-backend
```

```{{exec}}
```

Five checks, one minute each, in order — that discipline is what "senior" means in an outage channel.

### Hint

{{hint:Compress the whole list into one probe: the app's own healthcheck hitting the db through its service name.}}
