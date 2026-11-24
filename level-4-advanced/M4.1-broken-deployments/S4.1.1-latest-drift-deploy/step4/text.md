## Step 4 — Rehearse the Postmortem

Incidents end with a write-up. Fill this in (say it out loud, or write to /tmp/postmortem.txt):

```
WHAT: Deploys of shop-api broke though no release was cut.
WHY:  The tag shop-api:latest was re-pointed to different content;
      unpinned tags in the deploy manifest pull whatever is behind them.
FIX:  Pin by version + digest; forbid 'latest' in manifests (CI check).
WHY NOT CAUGHT: No digest pinning; no image-change alert between deploys.
```

Clean the lab:

```bash
docker rmi shop-api:latest shop-api:3.19 shop-api:pinned busybox:latest 2>/dev/null
```

```{{exec}}
```

You have now *lived* the most common Docker incident and closed it properly. The remaining Level 4 scenarios are variations on this theme: evidence → cause → pin → postmortem.

### Hint

{{hint:Real postmortems are blameless and concrete: timestamps, fingerprints, and one action item per cause.}}
