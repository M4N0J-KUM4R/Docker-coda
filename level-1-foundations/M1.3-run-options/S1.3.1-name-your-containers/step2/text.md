## Step 2 — Name Them on Purpose

Delete the anonymous ones, then run named containers. Clean up first:

```bash
docker rm -f $(docker ps -aq --filter ancestor=alpine:3.19)
```

```{{exec}}
```

Now run with `--name`:

```bash
docker run -dit --name demo-web alpine:3.19 sh
docker run -dit --name demo-db  alpine:3.19 sh
```

```{{exec}}
```

List again:

```bash
docker ps
```

```{{exec}}
```

Now every container announces what it is. One rule: names must be unique — two containers cannot share a name (you will meet `docker: Error: name already in use` one day; now you know why).

### Hint

{{hint:Useful names are short and say the job: api, db, cache, worker-1.}}
