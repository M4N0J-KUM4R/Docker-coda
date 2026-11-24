## Situation

Pager at 09:14. The payments service has crashed three times in the last hour. Nobody changed anything — "it was working yesterday". There is no step-by-step guide this time. You have a dead container and your head.

## Your Task

1. Look at the body: find the dead containers and how they died.
2. Read what the container said before it died.
3. Find the real cause in the app files, fix it, and prove the service stays up.

## What You Already Know

From S5.8.1 — Your Docker Bill Is Too High — Find the Waste — you already know:

- `docker system df`
- `docker ps -a --filter status=exited --format '{{.Names}} {{.Status}}'`
- `docker rm s581-dead1 s581-dead2`


## How Experts Think

Symptom → evidence → cause → fix. Never jump from symptom to fix.
