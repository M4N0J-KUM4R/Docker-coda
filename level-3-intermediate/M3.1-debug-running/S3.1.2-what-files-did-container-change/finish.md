## What Actually Happened

1. `docker diff` listed every file the writable layer changed: C changed, A added, D deleted.
2. `docker cp` rescued the changes out of the doomed layer.
3. The fix was rebuilt the proper way (source files + run), so it survives redeploys.

## Why This Matters

"Snowflake containers" — machines that only work because of invisible hand-edits — are a classic
source of 3 a.m. incidents. `docker diff` is how you audit them. Teams that let hotfixes live only
inside containers always lose them at the worst moment.

## Break It

Delete the rescued files and `docker rm -f hotfix-web` — the hotfix is unrecoverable. That blank
moment is the lesson: the writable layer is not a backup.

## Think About This

- `docker commit` can freeze a changed container into a new image. Why is it still an anti-pattern
  for fixes? (Nothing in git, no recipe, unreproducible — a snowflake with a tag.)
- Which is faster to audit at scale: `docker diff` per container, or logs that say who ran what?
  (That is why teams use immutable images and never exec-edit prod.)

## Challenge

Run a fresh nginx, delete a default config file inside it, and use `docker diff` to spot the `D`
line. Then put the file back from a fresh container of the same image using `docker cp`. You just
repaired a container from its image.

## Success Criteria

- You can audit any container's changes with `docker diff`.
- You can rescue files with `docker cp` before they vanish.

## Next up

S3.2.1 — The logs vanished because the app wrote them to a file inside the container.
