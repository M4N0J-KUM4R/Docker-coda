## What Actually Happened

1. A deploy script wrote garbage into a live data volume; one file died, others survived.
2. Triage discipline: freeze writers, inspect read-only, rescue survivors to a _separate_ volume,
   rebuild clean, restore with correct ownership.
3. Prevention: least-privilege mounts, nightly backups, and an honest postmortem with the real loss
   number.

## Why This Matters

Volumes outlive containers — including _your mistakes_ to them. The freeze→rescue→rebuild arc
applies to any data disaster (bad migration, runaway process, human error), and the tar backup
recipe is the cheapest insurance in Docker.

## Break It

Mount the damaged volume _writable_ during inspection and let a file browser "helpfully" regenerate
index files — you just overwrote evidence and possibly recoverable fragments. This is why `:ro` is
reflex, not preference.

## Think About This

- Why rescue to a separate volume instead of deleting garbage in place? (Deletes are forever; the
  garbage may hold fragments, and the scene may be needed for the postmortem.)
- Your backup runs nightly — what does that mean for today's writes? (You accepted an RPO of 24h.
  Say it out loud _before_ the incident, not during.)

## Challenge

Script the whole arc: `rescue.sh <good-volume> <rescue-volume>` — freeze check, ro-inspect, copy
survivors (all files that still `grep` as text), rebuild + chown, tar backup, print a loss report.
Test it by corrupting a practice volume. That script is a portfolio piece.

## Success Criteria

- You default to read-only in data triage.
- You rescue before repairing, to a separate volume.
- You leave with a backup habit and a prevention list.

## Next up

S4.5.2 — Backup before destroy: making the dangerous commands safe.
