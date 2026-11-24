## Step 2 — The Right Habit: Log to the Console

Fix the bad app *without rebuilding* by making it print to stdout too. Recreate it with the stream habit:

```bash
docker rm -f logs-bad
docker run -d --name logs-good2 alpine:3.19 sh -c \
  'while true; do echo "[$(date +%T)] request handled"; sleep 5; done'
docker logs logs-good2
```

```{{exec}}
```

Follow it live, like `tail -f`:

```bash
docker logs -f --tail 3 logs-good2
```

```{{exec}}
```

(Ctrl-C to leave; the app keeps running.)

**In simple words:** in containers, the log file is a lie. The console *is* the log. Docker collects it, timestamps it, and any log system (Loki, CloudWatch, an ELK stack) reads it from there.

### Hint

{{hint:Most frameworks have one switch for this: log to stdout. Docker's own nginx image even symlinks its access log to /dev/stdout — look: docker exec logs-good2 sh -c "ls -l /proc/1/fd/1" 2>/dev/null.}}
