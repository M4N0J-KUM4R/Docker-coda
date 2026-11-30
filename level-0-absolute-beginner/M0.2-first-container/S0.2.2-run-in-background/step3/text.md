# Step 3 — Check Whether nginx Is Still Running

The container is running in the background. How do you actually know?

## The command: `docker ps`

`docker ps` lists all running containers. Run it now:

```bash
docker ps
```{{exec}}

You should see a table with columns:

- `CONTAINER ID` — short version of that long hex string from Step 2
- `IMAGE` — `nginx:alpine`
- `COMMAND` — what the container is running (something with nginx)
- `CREATED` — when the container was started
- `STATUS` — `Up X seconds` (or minutes, or hours)
- `PORTS` — empty for now (we'll cover ports in Level 1)
- `NAMES` — `my-nginx-background`

The fact that `docker ps` shows your container with `STATUS: Up ...` is proof that nginx is running.

## Try a stopped container check too

Run:

```bash
docker ps -a
```{{exec}}

The `-a` flag means "all" — including stopped containers. You'll see `my-nginx-background` (running)
AND the old `my-nginx-foreground` (exited, if it still exists).

## Stop the background container

You're done with it for now. Stop it cleanly:

```bash
docker stop my-nginx-background
```{{exec}}

Docker sends a SIGTERM to nginx. nginx gracefully shuts down. The container stops but isn't removed
— `docker ps -a` will still show it.

Then remove it:

```bash
docker rm my-nginx-background
```{{exec}}

Verify it's gone:

```bash
docker ps -a
```{{exec}}

The container is gone. The image (`nginx:alpine`) is still on your machine — you can run it again
any time without pulling.

## When you've done all of the above

Click "Next" to wrap up.

---

## Hints

### Hint 1

`docker ps` lists running containers. `docker ps -a` lists all containers including stopped ones.

### Hint 2

To stop a running container: `docker stop <name>` To remove a stopped container: `docker rm <name>`

### Hint 3

If you want to skip the stop step and remove a running container directly, use `docker rm -f <name>`
(force).

### Hint 4

The commands in order:

```
docker ps
docker ps -a
docker stop my-nginx-background
docker rm my-nginx-background
docker ps -a
```
