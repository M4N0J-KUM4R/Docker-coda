Feel the pain of the old way first. Run a loop that asks the site for a page twice a second, then restart the container while the loop is running. The loop runs in the background (`&`) so one terminal is enough:

```bash
docker rm -f s551-loop 2>/dev/null
docker run -d --name s551-loop --network s551-net curlimages/curl:latest \
  sh -c 'for i in $(seq 1 30); do curl -s -o /dev/null -w "%{http_code}\n" http://s551-v1 || echo DOWN; sleep 0.3; done'
sleep 2 && docker restart s551-v1
sleep 12 && docker logs s551-loop | sort | uniq -c
```

You will see mostly `200`s and a few `000` or `DOWN`. Every stop-then-start deploy drops requests exactly like this.

```{{exec}}
```

### Hint

{{hint:If the log shows only 200s, the restart landed after the loop ended — remove s551-loop and run the three commands again.}}
