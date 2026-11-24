## Situation

A security review found a hole in your deploy: production pulls `myapp:latest`. Anyone who can push a new `latest` to the registry controls your production. The reviewer asks: "how do you KNOW the image you deployed is the one that passed tests?"

You cannot answer — yet. The fix is pinning by digest: deploy an exact image, named by its content, not by a mutable name.

## Your Task

1. Learn what a digest is — a fingerprint of the exact image content.
2. Find the digest of the image you built.
3. Write the digest into a deploy file and deploy exactly that digest.

## The Big Idea

A tag can change; a digest cannot. `myapp:v1` is a promise, `myapp@sha256:abc123...` is a fact.
