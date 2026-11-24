The latency doubled. Nothing changed in YOUR containers — so look for a neighbour. Someone deployed a batch job yesterday with no CPU limit:

```bash
docker run -d --name s621-neighbour busybox:latest sh -c 'while :; do :; done'
sleep 3
docker exec s621-api ping -c 10 s621-cache | tail -3
docker stats --no-stream
```

Compare pings: on a small (2 CPU) machine the number clearly grew. `docker stats` shows the neighbour eating a whole CPU. Same hosts, same network — one noisy process. (This effect is strongest on small machines; on big hosts it hides — which is exactly why it "happened overnight" in real life too.)

```{{exec}}
```

### Hint

{{hint:docker stats --no-stream is your one-command "who is eating the machine" report.}}
