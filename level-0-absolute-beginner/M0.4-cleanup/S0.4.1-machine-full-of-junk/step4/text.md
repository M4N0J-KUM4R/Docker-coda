# Step 4 — Deep Clean with `docker system prune`

Even after removing containers and images, Docker leaves behind "dangling" stuff — intermediate
build layers, orphaned volumes, stopped containers' writable layers, and so on. This stuff doesn't
show up in `docker ps` or `docker images`, but it takes up disk space.

`docker system prune` is the "clean everything that's not currently in use" command.

## Try this

```bash
docker system prune -f
```{{exec}}

(The `-f` flag skips the "are you sure?" prompt. Without it, Docker asks "Are you sure you want to
continue? [y/N]".)

## What you should see

Docker prints what it removed:

```
Deleted Containers:
0abc... (some hash)
1def... (some hash)

Deleted Networks:
some-network

Deleted Images:
untagged: some-image@sha256:...
deleted: sha256:...

Deleted build cache objects:
abc123...

Total reclaimed space: 12.5MB
```

(Your output will vary based on what was on the machine.)

## What prune removes (and what it doesn't)

`docker system prune` removes:

- All stopped containers
- All networks not used by at least one container
- All dangling images (images without a tag)
- All dangling build cache

It does NOT remove:

- Volumes (by default — use `--volumes` to include them, but be careful)
- Running containers
- Tagged images still in use
- Anything currently being used by a running container

That's why it's relatively safe — it only touches stuff that's clearly not in use.

## Verify the machine is truly clean

```bash
docker ps -a
docker images
docker system df
```{{exec}}

`docker system df` shows disk usage. You should see something like:

```
TYPE            TOTAL   ACTIVE  SIZE      RECLAIMABLE
Images          2       0       ...        ...
Containers      0       0       0B        0B
Local Volumes   0       0       0B        0B
Build Cache     0       0       0B        0B
```

(TOTAL: 2 images = the two you kept. ACTIVE: 0 = none currently in use by a running container. The
SIZE column shows how much disk those images take.)

## When the machine is clean

Click "Next" to wrap up.

---

## Hints

### Hint 1

`docker system prune -f` skips the confirmation prompt. Without `-f`, you'd type `y` to confirm.

### Hint 2

`docker system df` shows disk usage by Docker. Use it before and after prune to see how much you
reclaimed.

### Hint 3

`docker system prune --volumes` also removes unused volumes. BE CAREFUL — this can destroy data.
Only use it when you're sure no volumes contain anything you need.

### Hint 4

The exact commands:

```
docker system prune -f
docker ps -a
docker images
docker system df
```
