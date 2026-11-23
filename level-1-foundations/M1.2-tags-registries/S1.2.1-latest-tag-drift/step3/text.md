## Step 3 — Pin the Version (The Professional Habit)

Never let your systems depend on a moving tag. Always say the version:

```bash
docker pull alpine:3.19
```

```{{exec}}
```

Even better, in a Dockerfile you can pin by name-with-version like `alpine:3.19`, and later (Level 3) by digest — an unchangeable fingerprint like `alpine@sha256:abc123...`.

**The rule, in simple words:**

> In anything you write down (Dockerfile, compose file, CI job) — never use `latest`. Write the version you tested.

### Hint

{{hint:You may still run `latest` when just trying something out on your own machine. The rule is about things others will build and run.}}
