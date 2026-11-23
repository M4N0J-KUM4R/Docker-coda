## Step 1 — Create a Volume

One command:

```bash
docker volume create notes-data
```

```{{exec}}
```

Look at it:

```bash
docker volume ls
docker volume inspect notes-data
```

```{{exec}}
```

The `Mountpoint` line shows a real folder on this machine (something like `/var/lib/docker/volumes/notes-data/_data`). That folder is now managed by Docker and belongs to **no container**. It outlives every container you will ever run.

### Hint

{{hint:A volume is just a folder with a name that Docker promises not to delete when containers go away.}}
