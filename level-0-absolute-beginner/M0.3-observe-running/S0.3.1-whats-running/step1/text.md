# Step 1 — Use `docker ps` to See What's Running

I've started a few containers in the background for you. Let's find them.

## Try this

```bash
docker ps
```{{exec}}

## What you should see

A table with columns:

```
CONTAINER ID   IMAGE           COMMAND                  CREATED         STATUS         PORTS     NAMES
a1b2c3d4e5f6   nginx:alpine    "/docker-entrypoint.…"   1 minute ago    Up 1 minute              observer-nginx
b2c3d4e5f6a1   redis:alpine    "docker-entrypoint.s…"    1 minute ago    Up 1 minute              observer-redis
c3d4e5f6a1b2   alpine:3.19     "sleep 600"              1 minute ago    Up 1 minute              observer-alpine-1
d4e5f6a1b2c3   alpine:3.19     "sleep 600"              1 minute ago    Up 1 minute              observer-alpine-2
```

## Let's read the columns

- **CONTAINER ID** — short version of the full ID. You can use this in most commands instead of the
  name.
- **IMAGE** — what image this container was created from.
- **COMMAND** — what command the container is running. Notice `nginx` and `redis` show their
  entrypoint scripts, while `alpine` shows `sleep 600` — the command we passed in setup.
- **CREATED** — when the container was created.
- **STATUS** — `Up X minutes` means it's running. `Exited (0) X minutes ago` would mean it stopped
  cleanly.
- **PORTS** — empty for now. We'll cover this in Level 1.
- **NAMES** — the friendly name we gave via `--name`. If you don't specify one, Docker generates a
  random one like `clever_einstein`.

## Notice something

You should see FOUR running containers (nginx, redis, alpine-1, alpine-2). But you started a
`hello-world` container too, didn't you? It's not in the list.

Why? Because `hello-world` prints a message and exits. It's not running anymore. But it's not gone
either — `docker ps` just hides stopped containers by default.

That's what Step 2 is for.

## When you can see the running containers

Click "Next".

---

## Hints

### Hint 1

The command is just `docker ps`. No flags needed.

### Hint 2

If you see no containers listed, the setup might not have run. Try running `setup.sh` again, or run
`docker run -d --name observer-nginx nginx:alpine` yourself.

### Hint 3

The columns are: CONTAINER ID, IMAGE, COMMAND, CREATED, STATUS, PORTS, NAMES.

### Hint 4

Just run: `docker ps`
