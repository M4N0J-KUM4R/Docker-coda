## Step 3 — Change and Recreate

Make a change: add an environment line to `web` in compose.yaml:

````yaml
  web:
    image: nginx:alpine
    ports:
      - "8080:80"
    environment:
      - APP_ENV=dev
```{{copy}}

That is a snippet, not a command — copy it into the file you are editing.

Then:

```bash
docker-compose up -d
````{{exec}}

Compose recreates **only what changed** — `web` gets a new container, `cache` is untouched. Check it
took:

```bash
docker-compose exec web sh -c 'echo $APP_ENV'
```{{exec}}

`dev`. This edit-and-`up` loop is your daily workflow now. Finish with `docker-compose down`.

**The habits:** `up -d` to apply the file, `down` to strike the set, `logs` to see inside, `ps` to
see status.

### Hint

> **Hint:** If a port is taken, compose fails loudly — change the left side (8081:80) in the file,
> not on a command line. That is the point: the file is the truth.
