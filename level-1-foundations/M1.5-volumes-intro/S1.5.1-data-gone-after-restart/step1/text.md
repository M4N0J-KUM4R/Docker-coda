## Step 1 — The App Saves Its Notes

Play the app. Start a container and save a "user note" inside it:

```bash
docker run -dit --name notes-app alpine:3.19 sh
docker exec notes-app sh -c 'echo "milk, eggs" > /data/notes.txt'
docker exec notes-app cat /data/notes.txt
```

```{{exec}}
```

Saved. The app is happy. So far so good.

### Hint

{{hint:/data is just a folder the "app" chose for its files — inside the container, like always.}}
