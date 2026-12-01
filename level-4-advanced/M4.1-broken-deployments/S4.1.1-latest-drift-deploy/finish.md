## What Actually Happened

1. The tag moved under the deploy; same command, different content — that is the whole mystery.
2. Evidence: image ID fingerprint before/after, created-date, layer history.
3. Fix: version tag + digest pin + a "no latest" policy in manifests and CI.
4. Close: a blameless postmortem with one action item per cause.

## Why This Matters

This is the archetype of Docker incidents in production. Teams that pin digest-verified images and
gate CI on it never see this incident twice. You now hold both the technical fix and the
incident-writing habit.

## Break It

Try the _reverse_ trap: pin `alpine:3.19` in the manifest, but a teammate force-pushes a rebuilt
`alpine:3.19` to the registry with different content. Version pin alone can drift; only digest
survives. This is why regulated teams use digest pins everywhere.

## Think About This

- Which of your past projects deployed on `latest`? What would digest pinning have changed?
- How would you _alert_ on drift instead of discovering it in an outage? (A scheduled pull +
  fingerprint compare.)

## Challenge

Write a 5-line CI check (bash) that pulls `alpine:3.19`, compares its digest to a saved one, and
exits non-zero on drift. Run it. You just automated the incident away.

## Success Criteria

- You can catch and prove tag drift with fingerprints.
- You can pin by version + digest and forbid latest in manifests.
- You can write a blameless postmortem with a real action item.

## Next up

S4.1.2 — The container starts and exits instantly. Same deploy, new mystery.
