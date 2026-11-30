# Step 2 — Run the Same App Inside Docker

Maybe the script failed on this machine, maybe it ran fine — it depends on which Python this machine happens to have. Either way, the behavior depended on the machine. Now let's do something different.

Instead of asking this machine's Python to run the script, we'll ask Docker to bring its own Python — a Python that's exactly the version Ravi used, regardless of what's installed on this machine.

## A small mental model

Think of a container as a sealed shipping container. Inside the shipping container is everything the app needs: the Python interpreter, the script, the libraries. The shipping container doesn't care what's outside it. It just runs what's inside it.

The instruction for "build me a shipping container with Python 3.11 and Ravi's app inside it" is written in a file called a `Dockerfile`. There's already one in your working directory (the setup script put it there). Don't read it yet — just use it.

## Build the image

```bash
docker build -t ravis-app .
```{{exec}}
```

What this does, in plain English: "Docker, look at the Dockerfile in the current directory (`.`), follow its instructions, and produce a packaged-up image. Name it `ravis-app`."

You'll see Docker use Python 3.11 (already cached on this machine), copy `app.py` into the image, and tag the result. This takes a few seconds the first time.

## Run the image

```bash
docker run --rm --name ravis-app ravis-app
```{{exec}}
```

That says: "Docker, start a container based on the `ravis-app` image. When it exits, remove it (`--rm`). Give the running container the name `ravis-app`."

## Observe what happens

The script runs. It prints:

```bash
=== Ravi's App ===
Welcome to the home page.
Listing all users.
Showing user 42.
404 Not Found.
```

The exact same `app.py` that misbehaved (or depended on luck) on this machine now works identically everywhere.

## When you've seen the output

Click "Check" to verify the image was built correctly, then click "Next" to talk about what just happened.

---

## Hints

<details>
<summary><b>Hint 1</b></summary>
<p>Click each command block in order to run it: build first, then run.</p>
</details>

<details>
<summary><b>Hint 2</b></summary>
<p>If <code>docker build</code> says "Cannot connect to the Docker daemon", Docker isn't running. On Killercoda the daemon is already up — wait a few seconds and try again.</p>
</details>

<details>
<summary><b>Hint 3</b></summary>
<p>If <code>docker run</code> says "permission denied", prefix the command with <code>sudo</code>.</p>
</details>

<details>
<summary><b>Hint 4</b></summary>
<p>The two commands (in order):</p>
<ol>
<li><code>docker build -t ravis-app .</code></li>
<li><code>docker run --rm --name ravis-app ravis-app</code></li>
</ol>
</details>
```
