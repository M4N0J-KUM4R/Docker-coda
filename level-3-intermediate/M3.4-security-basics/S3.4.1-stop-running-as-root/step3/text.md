## Step 3 — Where Non-Root Bites (and How Pros Handle It)

Try the things root never notices:

```bash
docker exec userapp sh -c 'apk add curl'
docker run --rm -v /tmp/s341-data:/data userapp:1.0 sh -c 'echo hi > /data/x' 
ls -ln /tmp/s341-data 2>/dev/null
```

```{{exec}}
```

Two bites: cannot install packages (fine — installs belong in the *build*, not runtime), and files written to bind mounts are owned by `1000` (your host user may differ — the classic "permission denied" dance).

The professional pattern, all together in a Dockerfile:

```
FROM alpine:3.19
RUN adduser -D appuser
RUN mkdir /data && chown appuser /data
USER appuser
```

Own the folders you need *before* switching users. Clean up:

```bash
docker rm -f userapp
```

```{{exec}}
```

### Hint

{{hint:Named volumes dodge the uid dance — Docker copies the permissions on first use. That is another quiet reason pros prefer them.}}
