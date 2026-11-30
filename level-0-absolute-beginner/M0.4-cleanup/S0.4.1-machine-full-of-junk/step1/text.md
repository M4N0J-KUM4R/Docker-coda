# Step 1 — Survey the Mess

Before you delete anything, you need to know what's there. Real engineers never run cleanup commands
blindly — they survey first, decide what to keep, then clean up.

## Try these

List all containers (running and stopped):

```bash
docker ps -a
```{{exec}}

List all images:

```bash
docker images
```{{exec}}

Look at the output. Notice:

- **Running containers**: `useful-web`, `junk-experiment-1`, `junk-experiment-2`, `junk-redis-test`
- **Stopped containers**: `junk-old-hello`, `junk-failed-build`, `junk-crashed-app`
- **Images**: `nginx:alpine`, `python:3.11-slim`, `alpine:3.19`, `redis:alpine`, `busybox:latest`,
  `hello-world`, `junk:old-experiment`

Your team lead said to keep `nginx:alpine` and `python:3.11-slim`. Everything else can go. (The
`alpine:3.19` image is the base for `junk:old-experiment`, so once you remove the junk image, you
can remove alpine too — but only if nothing else uses it. We'll see how Docker handles this
dependency automatically.)

## When you've surveyed the mess

Click "Next" to start cleaning.

---

## Hints

### Hint 1

The two commands you need are `docker ps -a` (containers) and `docker images` (images).

### Hint 2

Pay attention to the NAMES column in `docker ps -a` and the REPOSITORY column in `docker images`.
The "junk-" prefix is a hint.

### Hint 3

You're not deleting anything yet. Just surveying. Don't run rm or rmi commands in this step.

### Hint 4

Just look at the output of `docker ps -a` and `docker images`. Then click Next.
