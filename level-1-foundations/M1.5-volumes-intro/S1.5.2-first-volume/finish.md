## What Actually Happened

1. `docker volume create notes-data` made a Docker-managed folder on the machine.
2. `-v notes-data:/data` mounted it into the container at `/data`; writes there went to the volume.
3. Removing and recreating the container did not touch the volume — the data survived.
4. Only `docker volume rm` (or pruning) deletes volume data.

## Why This Matters

This one flag is the difference between a demo and a real system. Every database container you will
ever run uses this pattern (`-v db-data:/var/lib/postgresql/data`). It also makes backups simple:
back up one folder, not containers.

## Break It

Run a second container on the _same_ volume:
`docker run --rm -v notes-data:/data alpine:3.19 cat /data/notes.txt` — it reads the same note. Two
containers, one storage. Useful (backups, sidecar jobs), and also a way to corrupt data if two apps
write carelessly.

## Think About This

- What happens to the data if you _update the image_ to a new version and redeploy? (Survives — that
  is exactly why volumes matter for upgrades.)
- When would you deliberately `docker volume rm`? (Carefully, and after a backup.)

## Challenge

Add a second note from a _different_ container, then read both notes from a third container. All
three shared one volume. Bonus: run `docker volume prune` in your head — what would it delete, and
would you let it?

## Success Criteria

- You can create a volume and mount it with `-v name:/path`.
- You can prove data survives container replacement.

## Next up

S1.6.1 — The website inside your container that your browser cannot reach (yet).
