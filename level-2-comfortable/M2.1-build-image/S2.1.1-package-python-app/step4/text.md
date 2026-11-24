Release version 1.1 of your app. Change one thing — the greeting — then rebuild under a NEW tag:

```bash
sed -i 's/Hello from my own image!/Hello from version 1.1!/' /tmp/s211-app/app.py
cd /tmp/s211-app && docker build -t myapp:1.1 .
docker run -d --name myapp11 -p 5001:5000 myapp:1.1
curl -s http://localhost:5001
```

The old image `myapp:1.0` is still there, untouched. Two versions can run side by side, each under its own tag. That is versioning — the habit that later makes rollback possible.

```{{exec}}
```

### Hint

{{hint:Check both exist with docker images myapp — 1.0 and 1.1 side by side, sharing the unchanged layers.}}
