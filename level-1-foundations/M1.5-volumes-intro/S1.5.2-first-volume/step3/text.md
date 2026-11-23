## Step 3 — Try to Destroy the Data

Kill the container as hard as you like:

```bash
docker rm -f notes-app
docker run -dit --name notes-app -v notes-data:/data alpine:3.19 sh
docker exec notes-app cat /data/notes.txt
```

```{{exec}}
```

`milk, eggs`. Still there. New container, old data — because the data never lived in the container.

It only dies if *you* delete the volume itself:

```bash
docker volume rm notes-data   # only when nothing uses it
```

Don't run that yet — a real volume with real data deserves respect.

**You now know the professional pattern:** container = replaceable, volume = keeps the data.

### Hint

{{hint:This time the verify script is happy to see the note survive the replacement.}}
