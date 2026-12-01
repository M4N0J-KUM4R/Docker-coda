# Step 2 — Use `docker ps -a` to See Stopped Containers Too

`docker ps` only shows running containers. That's not the whole picture. Stopped containers still
exist on disk — they take up space, they have IDs and names, you can start them again. You just need
to ask for them.

## Try this

```bash
docker ps -a
```{{exec}}

The `-a` flag stands for "all" — show all containers, running and stopped.

## What you should see

Same table as before, but with an extra row at the bottom:

```
CONTAINER ID   IMAGE           COMMAND                  CREATED         STATUS                      PORTS     NAMES
a1b2c3d4e5f6   nginx:alpine    "/docker-entrypoint.…"   2 minutes ago   Up 2 minutes                          observer-nginx
b2c3d4e5f6a1   redis:alpine    "docker-entrypoint.s…"    2 minutes ago   Up 2 minutes                          observer-redis
c3d4e5f6a1b2   alpine:3.19     "sleep 600"              2 minutes ago   Up 2 minutes                          observer-alpine-1
d4e5f6a1b2c3   alpine:3.19     "sleep 600"              2 minutes ago   Up 2 minutes                          observer-alpine-2
e5f6a1b2c3d4   hello-world     "/hello"                 2 minutes ago   Exited (0) 2 minutes ago              observer-hello
```

Notice `observer-hello` at the bottom. `STATUS: Exited (0) 2 minutes ago`. The `(0)` is the exit
code — 0 means success. `hello-world` printed its message and exited cleanly. It's not running, but
it's still here.

## The mental model

Think of stopped containers like parked cars. They're not moving, but they're still in the parking
lot. `docker ps` shows moving cars. `docker ps -a` shows all cars, including parked ones.

Why does this matter? Two reasons:

1. **Stopped containers take up disk space.** If you forget about them, your disk fills up. That's
   what `docker system prune` is for (next scenario).
2. **You can restart a stopped container** with `docker start <name>`. You don't have to
   `docker run` again — `run` creates a new container, `start` revives an existing one.

## Try this

Restart the stopped hello-world:

```bash
docker start observer-hello
```{{exec}}

What happened? `docker start` starts the container, but in detached mode by default. You don't see
the output. The container ran, printed its message again, and exited again. You can check:

```bash
docker ps -a --filter "name=observer-hello"
```{{exec}}

Look at the CREATED vs STATUS columns. CREATED is when the container was first created. STATUS will
show "Exited (0) ... ago" with a recent timestamp — proving it just restarted.

## When you've done all of the above

Click "Next" to learn how to filter the output.

---

## Hints

### Hint 1

The command is `docker ps -a`. The `-a` flag shows all containers, not just running ones.

### Hint 2

To restart a stopped container: `docker start <name>`. Note this is different from `docker run`,
which creates a NEW container.

### Hint 3

If `docker start observer-hello` doesn't seem to do anything, that's because by default it starts
detached. The container ran, printed its message, and exited — you just didn't see the output. Check
`docker ps -a` to see the new exit timestamp.

### Hint 4

The exact commands:

```
docker ps -a
docker start observer-hello
docker ps -a --filter "name=observer-hello"
```
