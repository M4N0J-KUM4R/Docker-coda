## Step 3 — Pin by Digest

Run the image by digest. Replace the digest below with *your* digest from step 2:

```bash
docker run --rm alpine@sha256:YOUR_DIGEST_HERE cat /etc/os-release
```

```{{exec}}
```

Docker ran the exact same files — no pointer involved. In a Dockerfile you would write:

```
FROM alpine@sha256:YOUR_DIGEST_HERE
```

Now nobody — not a publisher mistake, not an attacker, nobody — can change what your build uses.

**The ladder of pins, in simple words:**

- `alpine` — moving target, never use in real work
- `alpine:3.19` — good for almost everything
- `alpine@sha256:...` — bulletproof; the price is you must update it on purpose

### Hint

{{hint:Copy the digest from step 2 with your terminal's copy tool — digests are long and must be exact.}}
