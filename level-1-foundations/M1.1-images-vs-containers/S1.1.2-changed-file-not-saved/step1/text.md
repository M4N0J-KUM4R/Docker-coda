## Step 1 — Write a File Inside a Running Container

Start a container that stays alive, walk into it, and write a file.

```bash
docker run -dit --name writer alpine:3.19 sh
```

```{{exec}}
```

Now go *inside* the running container:

```bash
docker exec -it writer sh
```

```{{exec}}
```

Inside, write a very important file:

```bash
echo "do not lose me" > /tmp/important.txt
cat /tmp/important.txt
```

```{{exec}}
```

Leave the container with `exit` — the container keeps running.

### Hint

{{hint:`docker exec -it writer sh` means: open a shell inside the running container named "writer". Your prompt changes — you are inside now.}}
