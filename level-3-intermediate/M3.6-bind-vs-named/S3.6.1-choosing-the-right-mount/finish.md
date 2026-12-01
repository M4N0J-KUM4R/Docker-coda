## What Actually Happened

1. Bind mounts expose a host folder directly — instant, editable, host-shaped (paths, permissions).
2. Named volumes are Docker-managed drawers — portable, permission-sane, made for accumulating
   state.
3. The decision rule: bind what you edit, volume what accumulates, `:ro` what must not change.

## Why This Matters

Mis-choosing is expensive in both directions: a database on a bind mount inherits host permission
chaos and non-portable paths; development code in a volume can't be edited from your IDE. Getting
this right removes a whole class of "works on my machine" bugs.

## Break It

Bind-mount a host folder into a container running as uid 1000 while your host user is 1001 — write
fails, `permission denied`. Now you have _felt_ the classic bind-mount complaint that named volumes
avoid.

## Think About This

- Why do CI pipelines prefer volumes for caches? (No host path assumptions; parallel jobs get
  separate drawers.)
- What is the danger of bind-mounting `/` or `/var/run/docker.sock`? (The container can touch your
  host — the.sock is literally Docker's control panel.)

## Challenge

Add both to one container: bind-mount a `src/` folder for editing _and_ a named volume for its cache
directory. Inspect `.Mounts` and confirm one bind, one volume, one `:ro` config file. That container
is now a real dev environment.

## Success Criteria

- You can name the right storage type for edit/state/config cases instantly.
- You can audit any container's mounts from `.Mounts`.

## Next up

S3.7.1 — Cut an image from 800 MB to 25 MB with multi-stage builds.
