## Step 1 — Write the Whole App as YAML

Create `/tmp/s241/compose.yaml`:

```yaml
services:
  web:
    image: nginx:alpine
    ports:
      - "8080:80"
  cache:
    image: redis:alpine
```

```{{exec}}
```

**Read it simply:** two `services`. `web` is nginx with a port door like Level 1. `cache` is redis with nothing else — compose will run it on a private network automatically.

That is the whole app. File saved, no long run commands to memorize.

### Hint

{{hint:compose files are just your docker run flags, written down: image → image, ports → -p, environment → -e, volumes → -v.}}
