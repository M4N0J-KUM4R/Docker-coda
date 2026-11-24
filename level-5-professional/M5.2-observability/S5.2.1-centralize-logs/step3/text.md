A file from yesterday is history. For a live incident you want to watch the stream now. `docker logs -f` follows a container. Run both follows into one live file:

```bash
docker logs -f s521-app1 >> /tmp/s521-logs/live.log 2>&1 &
docker logs -f s521-app2 >> /tmp/s521-logs/live.log 2>&1 &
```

Wait about 5 seconds, then look:

```bash
tail -6 /tmp/s521-logs/live.log
```

Lines from both apps arrive in one stream. This little trick is what big log systems (Loki, the ELK stack) do for you at scale: many sources, one place, live.

Stop the followers when you are done:

```bash
pkill -f "docker logs -f"
```

```{{exec}}
```

### Hint

{{hint:The & at the end runs the command in the background so your terminal stays free.}}
