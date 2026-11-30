## What Actually Happened

- A digest is a fingerprint of the exact image bytes; a tag is a movable nickname.
- Writing the digest into a deploy file makes the release exact and reviewable.
- Deploying by digest means a registry change cannot touch what production runs.

## Why This Matters

"Who can push to our registry?" is a security question most teams cannot answer. With digest
pinning, the answer stops mattering: whatever is pinned is what runs. This closes a whole class of
supply-chain attacks with one habit.

## Break It

Push a NEW image under the same tag v1, then try to run "v1" again — you might get different bytes.
Your pinned digest stays safe. This contrast is the lesson.

## Think About This

Real teams add signing on top (a cryptographic signature saying "I built this digest"). Tools like
cosign do that. You just built the foundation signing relies on: the digest.
