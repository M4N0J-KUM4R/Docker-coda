Grow the stack: add a third service to the SAME file. Open /tmp/s241/compose.yaml and add:

```yaml
  viewer:
    image: alpine:3.19
    command: sleep 1000
```

Then start everything and test from inside the new box:

```bash
cd /tmp/s241 && docker compose -p s241 up -d
docker compose -p s241 exec viewer ping -c1 web
```

The viewer — a brand-new container you never configured — can already reach `web` by NAME. Compose put all three services on one private network and registered every name in it. One file, one command, one network.

```{{exec}}
```

### Hint

{{hint:If ping says "bad address", make sure all three services are up: docker compose -p s241 ps.}}
