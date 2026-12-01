## Step 3 — Fix the Order (The One Trick)

Rewrite the Dockerfile so the _rarely changing_ parts come first and the _often changing_ parts
last:

```bash
cat > /tmp/s221/Dockerfile <<'EOF'
FROM alpine:3.19
COPY requirements.txt /app/
RUN echo "fake dependency install" && sleep 3
COPY . /app
CMD ["sh", "/app/app.py"]
EOF
cat /tmp/s221/Dockerfile
```{{exec}}

One click writes the file and prints it back, so you can check it. To change a line, open the
**Editor** tab at the top of the page.

Now build twice: first normally, then after changing app.py only:

```bash
docker build -t fast:1.0 .
echo "app version 3" > app.py
docker build -t fast:1.0 .
```{{exec}}

The install layer stays `CACHED` this time — only the last `COPY` redid its work. Same image,
seconds instead of minutes. **Rule: copy dependencies first, install, copy code last.**

### Hint

> **Hint:** That is why S2.1.1 copied requirements.txt in its own step before COPY . . — you were
> already doing this trick.
