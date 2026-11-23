## Step 2 — Glue the Volume into a Container

Start the app again, but this time mount the volume at `/data`:

```bash
docker run -dit --name notes-app -v notes-data:/data alpine:3.19 sh
docker exec notes-app sh -c 'echo "milk, eggs" > /data/notes.txt'
docker exec notes-app cat /data/notes.txt
```

```{{exec}}
```

Reading that `-v` in simple words: `volume-name:path-inside-container`. When the app writes to `/data`, the bytes really land in the volume on the machine — outside the container.

### Hint

{{hint:-v notes-data:/data — left side is the storage, right side is where it appears inside the container.}}
