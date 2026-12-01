## Step 1 — Write the Whole App as YAML

Create `/tmp/s241/compose.yaml`:

```bash
cat > /tmp/s241/compose.yaml <<'EOF'
services:
  web:
    image: nginx:alpine
    ports:
      - "8080:80"
  cache:
    image: redis:alpine
EOF
cat /tmp/s241/compose.yaml
```{{exec}}

One click writes the file and prints it back, so you can check it. To change a line, open the
**Editor** tab at the top of the page.

**Read it simply:** two `services`. `web` is nginx with a port door like Level 1. `cache` is redis
with nothing else — compose will run it on a private network automatically.

That is the whole app. File saved, no long run commands to memorize.

### Hint

> **Hint:** compose files are just your docker run flags, written down: image → image, ports → -p,
> environment → -e, volumes → -v.
