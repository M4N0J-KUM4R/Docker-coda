## What Actually Happened

When you ran `docker run` without `-d`, Docker started the container in **foreground mode**. The
container's stdout and stderr were wired directly to your terminal. As long as the container's main
process was running, your terminal was occupied. The only way to get your shell back was to stop the
container (Ctrl+C).

When you added `-d` (detached mode), Docker started the container in the background. It printed the
container ID to your terminal and immediately gave you your shell back. The container kept running,
but its output went to a buffer (a "log") instead of your terminal. You could check on it any time
with `docker ps`.

Finally, you cleaned up: `docker stop` sent a polite "please shut down" signal to nginx; nginx
gracefully exited; the container stopped but stayed on disk. `docker rm` removed the stopped
container from disk. The image was untouched.

## Why This Matters

In production, almost every container you run will be detached. Web servers, databases, queues,
caches — all of them run in the background. If they ran in the foreground, your deployment script
would hang forever on the first container.

The pattern for "I want this service running in the background" is:

```bash
docker run -d --name <friendly-name> <image>
```

Then check on it with `docker ps`. Read its logs with `docker logs <name>`. Stop it with
`docker stop <name>`. Remove it with `docker rm <name>`.

You'll use this pattern hundreds of times.

## Break It

Want to see what happens when you forget `-d`?

Run nginx in the foreground again, but this time don't open a new tab. Just press Ctrl+C and watch
the output:

```bash
docker run --name my-nginx-foreground2 nginx:alpine
# (press Ctrl+C once you see it's running)
```

Then check the container's status:

```bash
docker ps -a --filter "name=my-nginx-foreground2"
```

Notice the `STATUS` column. It probably says `Exited (0)` — meaning the container stopped cleanly
when you pressed Ctrl+C.

But here's a subtler break: try running it with `docker start` (not `docker run`):

```bash
docker start my-nginx-foreground2
docker ps
```

The container is running again! `docker run` creates AND starts a container. `docker start` just
starts an existing (stopped) container. They're different commands.

Stop it again and remove it:

```bash
docker stop my-nginx-foreground2
docker rm my-nginx-foreground2
```

## Think About This

You ran nginx in the background with `-d`. But you couldn't actually reach nginx from your browser.
Why not?

(Hint: nginx inside the container is listening on port 80. But that port is _inside_ the container's
network. Your host machine has its own network. To reach the container's port 80, you need to tell
Docker to forward a host port to the container's port 80. That's the `-p` flag, which we'll cover in
Level 1.)

## Challenge

Run two detached containers at the same time and check both are running:

```bash
docker run -d --name web-one nginx:alpine
docker run -d --name web-two nginx:alpine
docker ps
```

You should see both `web-one` and `web-two` listed as "Up". Two containers, same image, both running
independently. This is the photograph-and-prints analogy again: one image, many containers.

When you're done, clean up:

```bash
docker rm -f web-one web-two
```

## Success Criteria

- You ran nginx in the foreground and saw your terminal get stuck
- You ran nginx with `-d` and got your shell back
- You used `docker ps` to verify the detached container was running
- You stopped and removed the container without deleting the image
- You understand the difference between `docker run` (creates + starts) and `docker start` (starts
  an existing stopped container)

Next up: **S0.3.1 — What's Running on This Machine?** You'll get comfortable with `docker ps` and
`docker ps -a`, the two commands you'll use more than any other in your Docker career.
