## Step 2 — List the Images on This Machine

The image was downloaded (or *pulled*) to this machine the first time you used it. Docker keeps images in a local store.

Look at what you have stored:

```bash
docker images
```

```{{exec}}
```

You should see a line like:

```
alpine    3.19    xxxxxx    ...
```

**Read the columns in simple words:**

- `REPOSITORY` — the name of the image (alpine)
- `TAG` — which version of it (3.19)
- `IMAGE ID` — a short fingerprint of the exact files

So when you ran `docker run alpine:3.19`, Docker said: "Do I have *alpine, version 3.19* in my store? Yes → run it. No → download it first."

### Hint

{{hint:If the image was already pulled (setup did it for you), `docker run` did not download anything. That is why it started so fast.}}
