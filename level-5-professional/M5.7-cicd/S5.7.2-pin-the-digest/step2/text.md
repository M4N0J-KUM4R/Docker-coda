Save the digest in a deploy file. This file is what production will read — not "latest", not even a
tag:

```bash
DIGEST=$(docker inspect --format '{{index .RepoDigests 0}}' localhost:5000/s572-app:v1)
echo "IMAGE=$DIGEST" > /tmp/s572-app/deploy.env
cat /tmp/s572-app/deploy.env
```{{exec}}

The line looks like `IMAGE=localhost:5000/s572-app@sha256:...`. Commit this file with your release.
Now the release IS an exact image — no surprises.

### Hint

> **Hint:** RepoDigests is the digest as stored in the registry — the one other machines will pull
> by.
