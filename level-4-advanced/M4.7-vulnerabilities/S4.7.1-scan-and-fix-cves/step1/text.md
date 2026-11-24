## Step 1 — Look Before You Scan: How Old Is the Base?

A scanner's top finding is usually the same: an old base image. See it yourself:

```bash
docker image inspect legacy-app:1.0 --format '{{.Created}}'
docker history legacy-app:1.0 | head -3
```

```{{exec}}
```

Built on `alpine:3.13` — years old, out of support. Every security fix published since simply is not in there. **The base image is 95% of your CVE surface.** Say that sentence in the security meeting; it is the whole strategy.

### Hint

{{hint:alpine versions are dated by year-ish (3.13 was 2021). docker history shows when the layers were baked.}}
