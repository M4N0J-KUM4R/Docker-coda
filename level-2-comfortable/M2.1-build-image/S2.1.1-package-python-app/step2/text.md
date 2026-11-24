## Step 2 — Build the Image

Turn the recipe into an image:

```bash
docker build -t myapp:1.0 .
```

```{{exec}}
```

Read it simply: `build` the `Dockerfile` in this folder (`.`), and name the result (`-t`) `myapp` version `1.0`.

You will see each line of your recipe run as a **step**. The end says something like `naming to docker.io/library/myapp:1.0`. Your image now exists:

```bash
docker images myapp
```

```{{exec}}
```

You are no longer only a Docker *user* — you are a Docker *maker*.

### Hint

{{hint:The first build downloads python:3.11-slim and pip packages, so it can take a minute. Step 3 makes the next builds fast.}}
