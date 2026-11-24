## Step 3 — Fix the Order (The One Trick)

Rewrite the Dockerfile so the *rarely changing* parts come first and the *often changing* parts last:

```
FROM alpine:3.19
COPY requirements.txt /app/
RUN echo "fake dependency install" && sleep 3
COPY . /app
CMD ["sh", "/app/app.py"]
```

```{{exec}}
```

Now build twice: first normally, then after changing app.py only:

```bash
docker build -t fast:1.0 .
echo "app version 3" > app.py
docker build -t fast:1.0 .
```

```{{exec}}
```

The install layer stays `CACHED` this time — only the last `COPY` redid its work. Same image, seconds instead of minutes. **Rule: copy dependencies first, install, copy code last.**

### Hint

{{hint:That is why S2.1.1 copied requirements.txt in its own step before COPY . . — you were already doing this trick.}}
