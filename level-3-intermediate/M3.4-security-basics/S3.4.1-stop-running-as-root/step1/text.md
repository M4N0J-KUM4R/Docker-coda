## Step 1 — The Audit: Who Am I In There?

Ask three popular images the same question:

```bash
docker run --rm alpine:3.19 whoami
docker run --rm nginx:alpine whoami
docker run --rm python:3.11-slim whoami
```

```{{exec}}
```

`root` almost everywhere. Even nginx's *worker* processes drop privileges, but its master (PID 1, the one Docker watches) is root.

**Why it matters, simply:** a container is not a fortress — it is a set of walls that have had holes before (and will again). If code inside escapes, it escapes *as root on your host*: all files, all secrets, all containers. Running as a normal user makes that escape far less powerful — the standard defence called **least privilege**.

### Hint

{{hint:whoami prints the current user's name. root is user id 0 — you will see ids again in step 3.}}
