## Situation

A new build just went out. Five minutes later the phones start: the app is broken. The team opens Slack. The first question is always the worst one: "can we get the old version back?"

Too often the answer is no — the old image was never tagged, so it is gone under a pile of untagged layers.

## Your Task

1. Tag every release image with a version, so old builds never disappear.
2. Deploy v2 and watch it be broken.
3. Roll back to v1 in under 60 seconds and prove v1 serves.

## What You Already Know

From S5.5.2 — Rolling Update with Health Gate — you already know:

- `docker run -d --name s552-good --network s552-net s552-web:good`
- `docker run -d --name s552-bad --network s552-net s552-web:broken`
- `docker rm -f s552-cand 2>/dev/null`


## The Big Idea

Rollback is only fast if the old version still exists. Tag it, keep it, and going back is one `docker run`.
