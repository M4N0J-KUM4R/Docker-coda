## Situation

Last month you ran `docker pull nginx` and got nginx 1.27. Today your teammate does the same — and gets 1.29. Same command, different software. Yesterday it worked, today it fails.

The villain is a single word: **latest**.

## Your Task

See exactly how the `latest` tag drifts, and pin your images so this can never happen to you.

## What You Already Know

From S1.1.2 — I Changed a File in the Container — Is It Saved? — you already know:

- `docker run -dit --name writer alpine:3.19 sh`
- `docker exec -it writer sh`
- `docker rm -f writer`


