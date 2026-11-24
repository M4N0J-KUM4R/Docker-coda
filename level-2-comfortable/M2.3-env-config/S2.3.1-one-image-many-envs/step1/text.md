## Step 1 — Defaults Baked In with ENV

Look at the provided recipe — it now uses `ENV`:

```bash
cd /tmp/s231
cat Dockerfile
```

```{{exec}}
```

`ENV KEY=value` sets variables **inside the image itself**. They are stored with the image and every container gets them. Build and run with no `-e` at all:

```bash
docker build -t env-app:1.0 .
docker run --rm env-app:1.0
```

```{{exec}}
```

`mode=development greeting=hello` — defaults straight from the image. `ENV` is for *sensible defaults*; `-e` is for *per-run overrides*.

### Hint

{{hint:ENV values are visible to anyone with the image (docker inspect). That is why ENV must never carry passwords.}}
