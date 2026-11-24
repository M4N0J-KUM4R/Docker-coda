## Step 3 — Fix the Right Way: Rebuild on Fresh

**Wrong fix:** delete/hide the scanner report. **Right fix:** new base, rebuild, re-scan. Bump the Dockerfile:

```bash
sed -i 's/alpine:3.13/alpine:3.19/' /tmp/s471/Dockerfile
docker build -t legacy-app:2.0 /tmp/s471 >/dev/null 2>&1
docker run --rm legacy-app:2.0 cat /etc/alpine-release
```

```{{exec}}
```

Re-scan the *new* image (Path A or the manual proxy):

```bash
docker scout cves legacy-app:2.0 2>/dev/null | head -15 || true
docker run --rm legacy-app:2.0 sh -c 'apk list -I 2>/dev/null | head -3'
```

```{{exec}}
```

The CVE table collapses — *because the base moved*, not because you tuned anything. Then pin the new base (S4.1's lesson): by version tag, digest in high-security shops.

### Hint

{{hint:This is why teams rebuild images on a schedule even with zero code changes — 'fresh base' is a maintenance task, like patch Tuesday.}}
