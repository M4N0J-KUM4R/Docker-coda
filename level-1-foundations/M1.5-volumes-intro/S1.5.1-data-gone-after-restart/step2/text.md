## Step 2 — The Restart

A deploy happens: the container is removed and a fresh one starts. That is exactly what `docker rm -f` + `docker run` does:

```bash
docker rm -f notes-app
docker run -dit --name notes-app alpine:3.19 sh
docker exec notes-app cat /data/notes.txt
```

```{{exec}}
```

`No such file or directory`. The notes are gone.

You predicted this in S1.1.2: files written inside a container live on the container's throwaway writable layer. The "app" saved faithfully — into a place that was deleted.

The fix is not "be careful with restarts". The fix is: **save the data somewhere the restart cannot reach.**

### Hint

{{hint:A container is meant to be replaceable. Anything you want to keep must live outside that replaceable part.}}
