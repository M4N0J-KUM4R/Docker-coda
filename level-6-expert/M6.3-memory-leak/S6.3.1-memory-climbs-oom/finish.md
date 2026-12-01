## What Actually Happened

The worker's script grows a string forever (the classic leak shape: grows, never frees). With no
limit, its appetite had no ceiling until the host's memory did — and then the kernel chose victims.

## Why This Matters

"Restart fixed it" is the most expensive sentence in operations: it hides a growing problem until
the night it cannot. A memory cap converts a host outage into a container restart, and your samples
convert a hunch into a bug report the app team can act on.

## Break It

Remove the `--memory` cap, then run three leaky workers at once. Watch `docker stats` until the host
sweats. That is what the on-call engineer inherited.

## Think About This

What monitors memory trends for your containers today? A 6-hour climb is invisible to "is it up?"
checks — it needs trend alerts (mem > 80% for 1h), not just health checks.
