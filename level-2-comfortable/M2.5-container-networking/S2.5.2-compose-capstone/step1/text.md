## Step 1 — The Stack File

Create `/tmp/s252/compose.yaml`:

```bash
cat > /tmp/s252/compose.yaml <<'EOF'
services:
  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_PASSWORD: studentpw
    volumes:
      - db-data:/var/lib/postgresql/data
  app:
    image: alpine:3.19
    command: sleep 1000
    depends_on:
      - db

volumes:
  db-data:
EOF
cat /tmp/s252/compose.yaml
```{{exec}}

One click writes the file and prints it back, so you can check it. To change a line, open the
**Editor** tab at the top of the page.

**Read it simply:** `db` runs postgres with a password (fine for a student lab — not for prod), and
its data folder is a named volume from the bottom of the file. `app` waits for `db` (`depends_on`)
and idles so you can exec into it.

Start the stack:

```bash
cd /tmp/s252
docker-compose up -d
```{{exec}}

### Hint

> **Hint:** The volumes: block at the bottom declares named volumes; services then mount them by
> name.
