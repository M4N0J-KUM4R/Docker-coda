## Step 3 — Find the Evidence

Like any debugger, look for the clue. Inside (or via `exec`) search the container's files:

```bash
docker exec websrv sh -c 'cat /etc/app-config.txt'
```

```{{exec}}
```

You found it: `APP_ENV=staging`. The "weird behaviour" is explained — the app thinks it is in staging.

You just did a real debugging move: **enter the container, read its actual files, find the actual state.** Also try `docker logs websrv` — the app's output is another window into it.

### Hint

{{hint:docker exec websrv sh -c '...' runs one command inside without opening a full shell — handy in scripts and quick checks.}}
