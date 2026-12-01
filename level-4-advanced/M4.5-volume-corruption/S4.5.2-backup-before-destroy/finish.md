## What Actually Happened

1. `prune`-style commands delete every _currently unmounted_ volume — "unused" includes stopped
   databases and nightly batches.
2. The universal backup recipe (ro-mount + tar) plus a file-list check makes a real backup.
3. Rehearsing the restore into a scratch volume proves the round trip before you rely on it.
4. Destruction by name, after the ritual, with the team informed.

## Why This Matters

Every engineer eventually runs a sweep flag on a shared machine — the difference between a story you
laugh about and one you don't is exactly this ritual. It also generalizes: drop tables, rm -rf,
kubectl delete — inventory, backup, verify, then act.

## Break It

Run the ritual but skip the restore rehearsal, then let the backup be subtly wrong (tar the wrong
volume). You discover it _during the incident_ — the moment rehearsal exists to prevent. Cost of
skipping: five minutes. Cost of skipping it for real: your data.

## Think About This

- Which of your volumes would you _dare_ to prune right now? What makes you sure? (Labels like
  `keep=true` are how teams encode that answer.)
- Where should backups live? (Not on the same disk as the volume — a second location is the point of
  insurance.)

## Challenge

Write `safe-prune.sh`: lists prune victims, tars each to /backups with a date, verifies every
archive's file list, then — only with a `--yes` flag — prunes. Test the no-flag path. That script
will be borrowed by every teammate who sees it.

## Success Criteria

- You can state exactly what any destructive Docker command will delete before running it.
- You back up and _verify_ before destroying anything you cannot recreate.
- You destroy by name, on purpose, with witnesses.

## Next up

S4.6.1 — The stack won't come up: a compose file under suspicion.
