# Step 2 — Run the Same App Inside Docker

The script didn't work on this machine. Now let's do something different.

Instead of asking this machine's Python to run the script, we'll ask Docker to bring its own Python — a Python that's exactly the version Ravi used, regardless of what's installed on this machine.

## A small mental model

Think of a container as a sealed shipping container. Inside the shipping container is everything the app needs: the Python interpreter, the script, the libraries. The shipping container doesn't care what's outside it. It just runs what's inside it.

The instruction for "build me a shipping container with Python 3.11 and Ravi's app inside it" is written in a file called a `Dockerfile`.

## Create the Dockerfile

Click the block below to create `Dockerfile` in your working directory:

```bash
cat > Dockerfile <<'DOCKEREOF'
FROM python:3.11-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
DOCKEREOF
```{{exec}}

Verify it was created:

```bash
cat Dockerfile
```{{exec}}

## Build the image

```bash
docker build -t ravis-app .
```{{exec}}

What this does, in plain English: "Docker, look at the Dockerfile in the current directory (`.`), follow its instructions, and produce a packaged-up image. Name it `ravis-app`."

You'll see Docker download Python 3.11, copy `app.py` into the image, and tag the result. This takes a few seconds the first time.

## Run the image

```bash
docker run --rm --name ravis-app ravis-app
```{{exec}}

That says: "Docker, start a container based on the `ravis-app` image. When it exits, remove it (`--rm`). Give the running container the name `ravis-app`."

## Observe what happens

The script runs. It prints:

```
=== Ravi's App ===
Welcome to the home page.
Listing all users.
Showing user 42.
404 Not Found.
```

The exact same `app.py` that failed a moment ago now works perfectly.

## When you've seen the output

Click "Check" to verify, then click "Next" to talk about what just happened.

---

## Hints

### Hint 1
Click each `{{exec}}` button in order: create Dockerfile, then build, then run.

### Hint 2
If `docker build` says "Cannot connect to the Docker daemon", Docker isn't running. Start it: `sudo systemctl start docker` or `service docker start`.

### Hint 3
If `docker run` says "permission denied", your user isn't in the `docker` group. Prefix commands with `sudo`, or run: `sudo usermod -aG docker $USER` and re-login.

### Hint 4
The three commands (in order):
1. Heredoc to create Dockerfile
2. `docker build -t ravis-app .`
3. `docker run --rm --name ravis-app ravis-app`
