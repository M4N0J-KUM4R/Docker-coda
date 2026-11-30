# Step 2 — Run the Same App Inside Docker

Maybe the script failed on this machine, maybe it ran fine — it depends on which Python this machine
happens to have. Either way, the behavior depended on the machine. Now let's do something different.

Instead of asking this machine's Python to run the script, we'll ask Docker to bring its own Python
— a Python that's exactly the version Ravi used, regardless of what's installed on this machine.

## A small mental model

Think of a container as a sealed shipping container. Inside the shipping container is everything the
app needs: the Python interpreter, the script, the libraries. The shipping container doesn't care
what's outside it. It just runs what's inside it.

The instruction for "build me a shipping container with Python 3.11 and Ravi's app inside it" is
written in a file called a `Dockerfile`. The setup script places it at `/root/Dockerfile`. Don't
read it yet — just use it.

## Build the image

> **Only run the command in the code block.** The paragraphs below explain what happened; they are
> not terminal input.

```bash
cd /root && docker build -t ravis-app .
```{{exec}}

> **What the command does:** Docker reads the `Dockerfile` in the current directory (`.`), follows
> its instructions, and builds an image named `ravis-app`.

Docker uses the Python 3.11 base image, copies `app.py` into the image, and tags the result. The
base image is pre-pulled by setup, so this step should finish quickly.

## Run the image

```bash
docker run --rm --name ravis-app ravis-app
```{{exec}}

That says: "Docker, start a container based on the `ravis-app` image. When it exits, remove it
(`--rm`). Give the running container the name `ravis-app`."

## Observe what happens

The script runs. It prints:

```
=== Ravi's App ===
Welcome to the home page.
Listing all users.
Showing user 42.
404 Not Found.
```

The exact same `app.py` that misbehaved (or depended on luck) on this machine now works identically
everywhere.

## When you've seen the output

Click "Check" to verify the image was built correctly, then click "Next" to talk about what just
happened.

---

## Hints

### Hint 1

Click each `{{exec}}` button in order: build first, then run.

### Hint 2

If `docker build` says "Cannot connect to the Docker daemon", Docker isn't running. On Killercoda
the daemon is already up — wait a few seconds and try again.

### Hint 3

If `docker run` says "permission denied", prefix the command with `sudo`.

### Hint 4

The two commands (in order):

1. `cd /root && docker build -t ravis-app .`
2. `docker run --rm --name ravis-app ravis-app`
