## What Actually Happened

- Stop-then-start always gives users a gap.
- Start-then-switch never does: the new container is running and checked before any traffic moves.
- A proxy reload moves traffic in milliseconds.

## Why This Matters

Downtime is not one big outage — it is a few seconds lost at every deploy, every day. Zero-downtime
deploys remove that whole class of pain, and they make deploys boring. Boring deploys get shipped
more often.

## Break It

Point the proxy at a container that is not running and reload. The proxy is happy; users get errors.
Moving traffic is only safe when you CHECK the new version first — which is exactly what the next
scenario adds.

## Think About This

Your platform does this for you (Docker Swarm, Kubernetes, most PaaS). But when it fails, you will
debug it. You just did the moving parts by hand once — keep that picture.
