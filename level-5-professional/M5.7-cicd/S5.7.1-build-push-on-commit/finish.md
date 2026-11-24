## What Actually Happened

- A registry stores images under `address/name:tag`.
- Build → tag → push is the whole loop behind every CI/CD system.
- The second build was fast because Docker reused unchanged layers.

## Why This Matters

Hand-made deploys differ every time, because people differ every time. A script makes every deploy identical. Add one trigger ("run after every push to dev") and you have continuous delivery.

## Break It

Change one file and run deploy.sh again — only the changed layers rebuild. Then break the Dockerfile (a typo) and run it: the script fails fast, BEFORE anything reaches the registry. Failing early is the other half of CI.

## Think About This

What does your team do that this script could do? List every manual deploy step. Each one is a place where a human can be tired one day.
