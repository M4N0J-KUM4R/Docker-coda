## What Actually Happened

1. Bind mounts expose real host permissions; container uid vs host uid mismatches bite both ways
   (denied writes, root-owned files).
2. Escape 1: align the uids (build with ARG UID, or share a group).
3. Escape 2: read-only bind in, named volume out, copy + chown once — no uid agreement needed at
   all.

## Why This Matters

This incident class blocks real onboarding ("why can't I save from the container?") and has burned
thousands of hours. With the two escapes, you choose the tool by environment instead of by trial and
error — and never again by 777.

## Break It

Remove `:ro` from the CI-style copy flow and let a "build" write into /src — it cannot (uid), and
_if it could_ (root image) your sources would be silently modified by a build. Seals exist for a
reason.

## Think About This

- Docker Desktop (Mac/Windows) _hides_ this pain with automatic uid translation — why do Linux CI
  machines still see it? (Real filesystem semantics under a real kernel.)
- What does that mean for "works on my Mac"? (Exactly the classic phrase — the translation layer is
  the difference.)

## Challenge

Write a `dev.sh` helper: builds the image with `--build-arg UID=$(id -u)`, runs the dev container
with your source bind-mounted, and drops you in a shell where saves work both ways. Test it with a
file created from each side. That script is a gift to your team.

## Success Criteria

- You can explain both directions of bind-mount pain in one breath.
- You can apply Escape 1 or Escape 2 correctly per environment.

## Next up

S4.3.1 — The web app can't reach the database.
