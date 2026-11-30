## What Actually Happened

1. Registries store images; Docker Hub is the default behind short names.
2. A digest (`sha256:...`) is the registry's fingerprint of the exact files — it cannot drift.
3. Running or building `image@sha256:...` pins the content itself, not a pointer.

## Why This Matters

Supply-chain attacks and "someone force-pushed a tag" incidents are real. Teams that must reproduce
a build months later (banks, hospitals, anyone audited) pin by digest and upgrade deliberately. You
met the tool they use.

## Break It

Type a digest with one wrong character and run it. `manifest unknown` — the registry has no image
with that fingerprint. Errors here are precise, which is exactly what makes digests trustworthy.

## Think About This

- If you pin by digest, how do you _get_ security updates? (You re-pin to a newer digest on purpose
  — automation can watch for new digests.)
- Where have you seen the word `sha256` before? (Git commits, downloads checksums — same idea:
  fingerprints.)

## Challenge

Tag tricks: run `docker tag alpine:3.19 my-alpine:test` and inspect `my-alpine:test`. Same IMAGE ID
— a tag is just another name for the same files. Then `docker rmi my-alpine:test` and confirm
alpine:3.19 still works.

## Success Criteria

- You can read a full registry address and say where images come from.
- You can pin an image by digest and explain when that is worth it.

## Next up

S1.3.1 — Naming your containers and keeping them tidy.
