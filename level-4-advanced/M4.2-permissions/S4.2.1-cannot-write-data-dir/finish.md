## What Actually Happened

1. The container's app uid (1000) and the data folder's owner (root) disagreed; the kernel said no.
2. `ls -ln` exposed the mismatch in numbers — the universal container language.
3. Proper fix: chown at build time (Dockerfile) or once at volume setup. Traps: chmod 777 and
   run-as-root.

## Why This Matters

Permission incidents dominate "worked locally, fails on the server" reports — because dev machines
run as the _same_ uid everywhere, and servers do not. Reading `ls -ln` and fixing ownership at the
source turns an hour of superstition into a two-minute fix.

## Break It

Change the app's uid to 1001 in one place (Dockerfile) but not another (docs) — new containers get
_both_ errors: old volume owned by 1000, new process 1001. Lesson: the uid is an API; document it,
don't change it casually.

## Think About This

- Why does `ls -l` (names) sometimes show "1000" instead of a name? (The image has no /etc/passwd
  entry for that uid — numbers stand alone.)
- OpenShift/Kubernetes run _all_ images with a random uid — which images survive that? (Ones that
  chown at build and don't hardcode uid 0 paths.)

## Challenge

Build a tiny "database" image: alpine + `adduser dbuser` + chown'd /data + USER dbuser. Run it with
a fresh named volume and prove the app writes without any runtime chown. That image is
deployment-safe on any orchestrator.

## Success Criteria

- You can read `ls -ln` and name the mismatch in one look.
- You fix ownership at the source and refuse 777.

## Next up

S4.2.2 — Bind-mount permission hell, the sequel.
