## Situation

Your Dockerfile is fine, but every build takes two minutes — even when you only changed one line of app code. Teammates complain. CI bills you for it.

## Your Task

Learn how build layers and the cache work, then reorder your Dockerfile so code-only changes rebuild in seconds.

## What You Already Know

From S2.1.2 — CMD vs ENTRYPOINT: Which One When? — you already know:

- `docker build -t cmd-img -f Dockerfile.cmd .`
- `docker run --rm cmd-img echo goodbye`
- `docker build -t ep-img -f Dockerfile.entrypoint .`


