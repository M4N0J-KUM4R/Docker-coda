## What Actually Happened

- By default a container's file system is writable. Anyone inside can change anything.
- `--read-only` locks it. Writes are refused.
- `--tmpfs` gives back one small, memory-backed writable folder for temp files.

## Why This Matters

Attackers need somewhere to write. A read-only container takes that away: their tools cannot be planted, your app's files cannot be swapped. It is one of the cheapest big security wins in Docker.

## Break It

Run the read-only container without the tmpfs and make the app need a temp write. It crashes or misbehaves — locking without a door breaks honest apps too.

## Think About This

What would you do for data that must survive (a database file)? Not tmpfs — a volume. When is memory-backed storage the right answer, and when is a volume?

## Challenge

Run nginx with `--read-only` plus a tmpfs for `/var/cache/nginx` and `/var/run`. Read its error log to find every path it wants to write, and open only those doors.

## Success Criteria

- You can run a container with `--read-only`.
- You can add exactly the writable paths an app needs with `--tmpfs`.
- You can explain why this matters for security.

## Next up

S5.4.1 — Stop Putting Passwords in the Dockerfile.
