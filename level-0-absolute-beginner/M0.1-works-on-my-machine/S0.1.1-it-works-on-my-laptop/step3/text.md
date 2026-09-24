# Step 3 — What Just Happened?

Take a moment. Same script. Same file. Two completely different outcomes.

| Where it ran              | What happened                                  |
|---------------------------|------------------------------------------------|
| Directly on this machine  | Failed (wrong Python version, or no Python)    |
| Inside a Docker container | Worked perfectly                               |

## What Docker actually did

When you ran `docker build`, Docker read the Dockerfile. The Dockerfile said:

1. `FROM python:3.11-slim` — start from a pre-made image that contains Python 3.11 (and nothing else — that's why it's called "slim").
2. `WORKDIR /app` — inside the image, create a directory called `/app` and make it the working directory.
3. `COPY app.py .` — copy `app.py` from the build context (your current directory) into `/app` inside the image.
4. `CMD ["python", "app.py"]` — when someone runs this image, run `python app.py` by default.

The result is a single, self-contained package: Python 3.11 + Ravi's script. That package doesn't know or care what Python version is on your host. It brings its own.

When you ran `docker run ravis-app`, Docker started a container from that image. The container ran `python app.py` inside its own sealed environment, using the Python 3.11 that was baked into the image. The script worked because the Python inside the container supports the `match` statement.

## The mental model — one more time

Think of a container as a sealed shipping container with a complete working environment inside it. The shipping container doesn't care what's on the dock (your host machine). It just runs what's inside it.

This is why Docker exists. The same image runs on your laptop, on the server, on the cloud, on your colleague's machine — and it produces the same result every time, because it carries its own environment with it.

## When you're ready

Click "Next" to see what to do next, and to think about an edge case.

---

## Hints

This step is mostly conceptual — no command needed. But if you want to inspect what's inside the image:

### Hint 1
You can see what Python version is inside the image:

```bash
docker run --rm ravis-app python --version
```{{exec}}

### Hint 2
You can see what files are inside the image:

```bash
docker run --rm ravis-app ls -la /app
```{{exec}}

### Hint 3
You can see the layers and instructions that built the image:

```bash
docker image history ravis-app
```{{exec}}

### Hint 4
The point of this step is conceptual — just click Next when you understand why the script worked inside Docker but not outside.
