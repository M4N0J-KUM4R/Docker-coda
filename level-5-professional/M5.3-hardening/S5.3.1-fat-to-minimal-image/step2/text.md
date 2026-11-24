Rewrite the Dockerfile. Three rules: slim base, no package installs, no extra files.

Save this as `/tmp/s531-app/Dockerfile` (replace the old one):

```dockerfile
FROM python:3.12-slim
COPY app.py /app/app.py
CMD ["python", "/app/app.py"]
```

Build and measure the new image:

```bash
cd /tmp/s531-app && docker build -t s531-slim .
docker images s531-slim s531-fat
```

Much smaller. Same Python, same app — no vim, no wget, no full Debian toolset.

```{{exec}}
```

### Hint

{{hint:-slim is the same Python on a much smaller base. Real distroless images (gcr.io/distroless) go even further: no shell at all.}}
