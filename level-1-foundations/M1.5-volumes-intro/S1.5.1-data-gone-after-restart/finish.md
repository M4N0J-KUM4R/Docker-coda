## What Actually Happened

1. The "app" wrote its data to `/data` inside the container — the container's writable layer.
2. Replacing the container deleted that layer. Saved data died with it.
3. No amount of careful restarting fixes this; the data must live _outside_ the container.

## Why This Matters

This is the exact bug behind "we lost the database when we redeployed". Containers are built to be
replaced — that is a feature. Volumes exist so your data can be replaceable-safe too.

## Break It

Repeat the loss but with `docker stop` + `docker start` instead of `rm` + `run`. The data survives —
stopping is not replacing. Knowing exactly where the line is makes you calm in incidents instead of
panicked.

## Think About This

- Why doesn't everyone just use bind mounts to a home folder for everything? (Permissions,
  portability, and "works on my machine" messes — Level 3 digs in.)
- If the container is replaced 100 times a day, where do your logs go?

## Challenge

Recreate the loss, then run `docker container inspect notes-app --format '{{json .Mounts}}'` and
look at the Mounts list — it shows exactly which parts of the container can hold data, and none of
them are safe yet.

## Success Criteria

- You can explain, in simple words, why the notes disappeared.
- You can name the safe place for saved data: a volume.

## Next up

S1.5.2 — Create your first volume and make the notes unkillable.
