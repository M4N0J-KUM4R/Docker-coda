## What Actually Happened

Ravi wrote a Python script using the `match` statement, which only works in Python 3.10 or newer.
Ravi's laptop has Python 3.11, so the script worked for him. The server had an older Python (or none
at all), so the same script failed there.

When you ran `docker build`, Docker packaged Python 3.11 together with the script into a single
image. When you ran `docker run`, Docker created a container from that image — a sealed environment
with its own Python that doesn't care what's on the host.

The script worked inside the container because the container's Python is 3.11, regardless of what
Python the host has (or doesn't have).

## Why This Matters

This is the single most important problem Docker solves. It's called the "works on my machine"
problem, and it has plagued software teams for decades.

Before Docker, the typical deployment conversation went like this:

> **Developer**: It works on my machine. **Ops engineer**: Then ship your machine.

Docker is, in a very real sense, the answer to that joke. Docker lets you actually ship your machine
— or at least the parts of it that your app needs to run.

Every team that has more than one environment (dev, staging, prod) has the works-on-my-machine
problem. Every team that has more than one developer has the works-on-my-machine problem. Docker is
the standard solution.

## Break It

Want to confirm that Docker is really the thing solving the problem, not luck?

Remove the image and try running the script directly again:

```bash
docker rmi ravis-app
cd /root && python3 app.py
```{{exec}}

You should see the same failure you saw in Step 1. The script hasn't changed. The host hasn't
changed. Only the Docker image is gone. That proves it was Docker that made the difference.

Rebuild when you're done:

```bash
cd /root && docker build -t ravis-app .
```{{exec}}

## Think About This

Suppose Ravi's script depended not just on Python 3.11, but also on a specific version of a Python
package like `requests==2.31.0`. The server has `requests==2.20.0` installed system-wide. Would
Docker still solve the problem? Why or why not?

(Hint: think about where `pip install` happens — inside the image build, or inside the running
container.)

## Challenge

Modify `/root/Dockerfile` so the image installs the `requests` package before running the script.
Then add a line to `/root/app.py` that imports `requests` and prints its version:

```bash
# Add to app.py (using your favorite editor, or use cat >>):
cd /root && cat >> app.py <<'EOF'
import requests
print(f"requests version: {requests.__version__}")
EOF
```{{exec}}

```bash
# Update Dockerfile to install requests:
cd /root && cat > Dockerfile <<'EOF'
FROM python:3.11-slim
WORKDIR /app
RUN pip install --no-cache-dir requests==2.31.0
COPY app.py .
CMD ["python", "app.py"]
EOF
```{{exec}}

Rebuild and run:

```bash
cd /root && docker build -t ravis-app .
docker run --rm --name ravis-app ravis-app
```{{exec}}

Confirm it prints the requests version. Then run
`python3 -c "import requests; print(requests.__version__)"` directly on the host — and notice
whether the version matches.

This is your first taste of "the image carries its own dependencies." Hold onto this idea. Every
scenario from here on builds on it.

## Success Criteria

- You tried to run `app.py` directly and saw it fail
- You built the `ravis-app` image from the Dockerfile
- You ran the image and saw the script work
- You understand that Docker solved the problem by carrying its own Python

Next up: **S0.2.1 — Run Hello World**. You'll run your very first pre-built container from Docker
Hub, without writing a Dockerfile. That's how most people's Docker journey actually starts.
