## Step 2 — Scan (Two Paths, Same Lesson)

**Path A — docker scout** (built into modern Docker Desktop/Engine):

```bash
docker scout cves legacy-app:1.0 2>/dev/null | head -30 || echo "scout not available on this engine"
```

```{{exec}}
```

**Path B — no scanner? Read the proxies yourself.** The scanner automates what you can reason about: *how old is every package in here?*

```bash
docker run --rm legacy-app:1.0 sh -c 'cat /etc/alpine-release 2>/dev/null; apk list -I 2>/dev/null | head -5'
```

```{{exec}}
```

An openssl from 2021 with public CVEs since — on an unsupported base. Whether the scanner prints a table or you reason it out, the verdict is identical: **do not ship this**.

### Hint

{{hint:Scanners differ (scout, trivy, grype) but all read the same CVE databases. The skill is reading severity and exploitability, not collecting tools.}}
