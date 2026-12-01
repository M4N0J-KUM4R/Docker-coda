## Step 3 — Trick 2: Clean Up in the _Same_ Layer

Remember the cache rule: each RUN is its own layer, and layers are read-only. So this does **not**
shrink the image:

```
RUN apt-get update && apt-get install -y curl
RUN rm -rf /var/lib/apt/lists/*    # too late — the download junk is in the layer above
```

The cleanup must happen **in the same RUN line** as the mess-making:

````
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*
```{{copy}}

That is a snippet, not a command — copy it into the file you are editing.

For `apk add --no-cache` you already get this for free. Write the fixed one-liner into your
Dockerfile, rebuild as `fat:3.0`, and weigh:

```bash
docker build -t fat:3.0 .
docker images | grep fat
````{{exec}}

**The rule:** whatever you download or unpack during a build, delete _in the same RUN line_.

### Hint

> **Hint:** For the true heavyweight cut — compiling in one image, shipping only the result — that
> is multi-stage builds, coming in Level 3.
