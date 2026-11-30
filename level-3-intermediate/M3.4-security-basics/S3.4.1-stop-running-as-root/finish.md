## What Actually Happened

1. Nearly every stock image runs as root — audit with `whoami` / `docker top`.
2. `USER 1000` (or a created user) demotes the process; the kernel now limits what an escape can
   touch.
3. Non-root trades a little convenience (installs, mount ownership) for a lot of safety — handled
   with `adduser` + `chown` at build time.

## Why This Matters

Least privilege is the cheapest security you will ever buy: one Dockerfile line per image. Security
scanners flag it, regulators ask for it, and real container-escape stories end differently because
of it. Pair it later with read-only filesystems (`--read-only`) and dropping capabilities
(`--cap-drop=all`).

## Break It

Run `docker run --rm --user 0 alpine:3.19 whoami` — root again, the run flag overrides the image
(useful in labs, dangerous in prod). Also try `--cap-drop=all --security-opt no-new-privileges` and
feel how much _still_ works.

## Think About This

- nginx wants port 80 — a root-only port. How does the official image reconcile that with non-root
  workers? (Master binds the port as root, then drops to a worker user. Your app should prefer
  ports >1024, e.g. 8080, and stay non-root.)
- Why do read-only filesystems pair so well with volumes? (Code and system files: nobody writes.
  Data: volume, writable.)

## Challenge

Harden the Level 2 Python app: create a user in its Dockerfile, chown /app, USER it, rebuild, and
prove with `docker top` + `docker exec ... whoami` that the flask process is demoted. Watch for the
write-permission bite on any temp folder the app uses.

## Success Criteria

- You audit the run-as user of any image in two commands.
- Your own images run as non-root, with build-time user + ownership.

## Next up

S3.5.1 — Design your own network topology with custom bridges.
