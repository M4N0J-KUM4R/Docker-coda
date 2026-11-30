## What Actually Happened

1. Image size comes mostly from the base image plus what build steps leave behind.
2. Smaller base (alpine, slim variants) = instant big cut.
3. Deleting download junk only helps if done in the same RUN layer — layers are read-only
   afterwards.

## Why This Matters

Smaller images mean faster pulls (every server, every deploy), cheaper storage and registry bills,
and a smaller attack surface — fewer tools for an attacker to abuse. Teams treat image size as a
tracked number.

## Break It

Rebuild the original fat Dockerfile twice and compare `fat:1.0` with `fat:3.0` in `docker images`.
The app is identical — the waste was all packaging.

## Think About This

- Why are layers read-only? (Sharing! 10 images based on alpine:3.19 store those files once.)
- Your image needs `curl` at runtime to call health checks — is deleting curl still right? (No: slim
  down what you _don't_ need at runtime.)

## Challenge

Look at the actual weight: `docker history fat:1.0` shows each layer's size. Find the fattest layer,
then check `docker history fat:3.0`. You can now _read_ where megabytes live.

## Success Criteria

- You can name the two big levers: base image and same-layer cleanup.
- You can use `docker history` to find weight in any image.

## Next up

S2.3.1 — One image, every environment.
