## Step 3 — Third Check: Is the Port Actually Serving?

Test the door from the outside, then from the inside:

```bash
curl -s --max-time 3 http://127.0.0.1:18080 || echo "no answer from outside"
docker exec shop-api sh -c 'command -v curl wget nc || echo "no client tools in the image"'
```

```{{exec}}
```

Outside: nothing answers. Inside: the image is too small for curl/wget/nc — common and fine. The trick professionals use: run a *separate* client container on the **same network** to probe:

```bash
docker run --rm --network container:shop-api alpine:3.19 \
  sh -c 'nc -z -w2 127.0.0.1 8080 && echo PORT OPEN || echo PORT CLOSED'
```

```{{exec}}
```

`PORT CLOSED`. Now the picture is complete: process alive, port never opened — the app died *before* binding. Cause found: stuck "waiting for lock". You did a full triage with four commands, touching nothing.

### Hint

{{hint:--network container:shop-api shares the target's network stack — you probe its localhost directly. A tool worth remembering.}}
