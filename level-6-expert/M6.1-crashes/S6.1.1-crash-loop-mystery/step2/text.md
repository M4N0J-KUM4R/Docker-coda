A dead container keeps its last words. Ask for them:

```bash
docker logs s611-payments
docker inspect -f '{{.State.Error}} started={{.State.StartedAt}} finished={{.State.FinishedAt}}' s611-payments
```

The log line is a sentence from the app: it complains about a config check. That narrows it from "everything" to "one file". Timestamps tell you it died immediately — a crash on start, not after hours.

```{{exec}}
```

### Hint

{{hint:Logs first, code second. Most "mystery" crashes confess in logs within one minute.}}
