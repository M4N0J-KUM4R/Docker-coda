Deploy the "database" the right way: data on a named volume, and prove the write path:

```bash
docker rm -f s661-db
docker run -d --name s661-db -v s661-data:/var/lib/db busybox:latest sleep 3600
docker exec s661-db sh -c 'dd if=/dev/zero of=/var/lib/db/realfile bs=1M count=50 2>&1 | tail -1'
docker inspect -f '{{range .Mounts}}{{.Type}} {{.Destination}}{{"\n"}}{{end}}' s661-db
```

The inspect output must say `volume /var/lib/db`. The db now writes to the fastest layer you measured, and the data survives restarts — speed AND safety.

```{{exec}}
```

### Hint

{{hint:Named volume for data the app owns; bind mount only when the HOST must own the files (config, code you edit).}}
