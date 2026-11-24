## Step 1 — First Check: Logs

Every triage starts the same way, in this order: **logs first**.

```bash
docker logs shop-api
```

```{{exec}}
```

The app says it started and is "waiting for lock". So the process is alive but stuck *before* serving. That single sentence just halved your search space: the problem is inside the app's logic, not the network, not the image, not Docker.

> Logs first, always. They are the app telling you what it did with its time.

### Hint

{{hint:Add -f to follow logs live (Ctrl-C to leave) and --tail 50 to see only recent lines on chatty apps.}}
