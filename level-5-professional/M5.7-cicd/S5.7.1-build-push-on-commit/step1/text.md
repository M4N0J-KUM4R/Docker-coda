First build the image. Then start a registry — a small server whose whole job is storing images. Docker Hub is one; here you run your own, on port 5000:

```bash
cd /tmp/s571-app && docker build -t s571-app .
docker run -d --name s571-registry -p 5000:5000 registry:2
curl -s localhost:5000/v2/_catalog
```

The catalog answers `{"repositories":[]}` — an empty registry, waiting for your image.

```{{exec}}
```

### Hint

{{hint:registry:2 is the official image store. Companies run one of these (private) so images never leave their network.}}
