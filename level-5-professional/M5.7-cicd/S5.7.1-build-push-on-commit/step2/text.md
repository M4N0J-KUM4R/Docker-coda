A registry image name has two parts: `address/name:tag`. Tag your image with the registry address, then push:

```bash
docker tag s571-app localhost:5000/s571-app:v1
docker push localhost:5000/s571-app:v1
curl -s localhost:5000/v2/_catalog
```

Your image now lives in the registry. Anyone on the team (or any build server) can pull it:

```bash
docker rm -f s571-pull 2>/dev/null
docker run --name s571-pull localhost:5000/s571-app:v1
docker logs s571-pull
```

```{{exec}}
```

### Hint

{{hint:If the tag part feels odd: you are not renaming the image, you are writing a second label (a pointer) on it.}}
