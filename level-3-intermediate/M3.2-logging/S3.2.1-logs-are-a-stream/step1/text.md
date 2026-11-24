## Step 1 — The Bad App: Empty Logs

Docker collects everything the app prints to **stdout** (the console). Ask both apps for their logs:

```bash
docker logs logs-good
docker logs logs-bad
```

```{{exec}}
```

`logs-good` is full of lines. `logs-bad` is silent — the app is writing perfectly, but into `/var/log/app.log`, a file inside its own throwaway layer. Docker never sees those bytes.

Where does the "lost" log go? Read it directly — this is the only way with a misbehaving app:

```bash
docker exec logs-bad cat /var/log/app.log
```

```{{exec}}
```

The lines were there all along — trapped. Delete that container tomorrow and the history is gone forever.

### Hint

{{hint:stdout is the conveyor belt to the outside. A file inside the container is a diary locked in a burning building.}}
