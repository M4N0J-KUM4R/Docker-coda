## Step 1 — See Environment Variables

Run a container that shows the settings it received:

```bash
docker run --rm alpine:3.19 env
```

```{{exec}}
```

`env` prints environment variables — small `KEY=value` notes the app can read. Some are Docker's own (`HOSTNAME`, `PATH`). Now hand it one of your own with `-e`:

```bash
docker run --rm -e GREETING="hello from dev" alpine:3.19 env
```

```{{exec}}
```

There it is, in the list. The image is the same. The *setting* changed.

### Hint

{{hint:-e stands for "environment". You can pass it many times: -e A=1 -e B=2.}}
