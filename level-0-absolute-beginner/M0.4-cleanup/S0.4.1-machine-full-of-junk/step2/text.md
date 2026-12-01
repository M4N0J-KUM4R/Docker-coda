# Step 2 — Stop and Remove All Containers

Time to clean. First, all containers go. None of them are needed — even `useful-web` was just an
experiment in the messy setup.

## Stop all running containers

You could stop them one by one. But there's a faster way. Recall from S0.3.1 that you can use
`--filter` and `--format` to get a list, then pipe it.

Try this:

```bash
docker stop $(docker ps -q)
```{{exec}}

`docker ps -q` (the `-q` flag means "quiet") prints just the container IDs, one per line. The
`$(...)` runs that list and feeds it to `docker stop`. So this stops every running container in one
command.

Verify they're all stopped:

```bash
docker ps
```{{exec}}

Should print just the header row, no containers.

## Remove all stopped containers

Now remove them all:

```bash
docker rm $(docker ps -aq)
```{{exec}}

`docker ps -aq` is "all containers, quiet" — prints the IDs of every container, running or stopped.
`docker rm` removes them all. (If any were still running, you'd get an error for those — use
`docker rm -f` to force.)

Verify they're gone:

```bash
docker ps -a
```{{exec}}

Should print just the header row. The machine is now container-free.

## When all containers are gone

Click "Next" to clean up the images.

---

## Hints

### Hint 1

`docker ps -q` prints just container IDs (running containers only). `docker ps -aq` prints IDs of
ALL containers, including stopped.

### Hint 2

`docker stop $(docker ps -q)` stops every running container.

### Hint 3

`docker rm $(docker ps -aq)` removes every container. If you get "container is running" errors, use
`docker rm -f` to force.

### Hint 4

The exact commands:

```
docker stop $(docker ps -q)
docker rm $(docker ps -aq)
docker ps -a
```
