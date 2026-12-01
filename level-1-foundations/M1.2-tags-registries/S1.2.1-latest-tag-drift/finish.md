## What Actually Happened

1. A tag is a movable pointer from a name to a set of files.
2. `latest` is just a pointer the publisher moves whenever they like.
3. Two tags with the same IMAGE ID are the same files; one tag with different IDs over time is the
   drift.
4. Pinning the version (`alpine:3.19`) freezes the pointer you depend on.

## Why This Matters

"The Deployment Worked Yesterday and Fails Today" is one of the most common Docker incidents, and
untagged or `latest` pulls are behind many of them. Teams pin versions so a pull on Monday and a
pull on Friday give the exact same software.

## Break It

Run `docker pull alpine:latest` twice a few weeks apart in real life — or imagine your CI doing
that. New files, same command, no warning.

## Think About This

- Your app image is `myapp:latest` in production. A teammate pushes a broken build. What does the
  next `docker-compose pull` do?
- Version tags can also be re-pushed by mistake — later (Level 3) you will pin by digest, which can
  never move.

## Challenge

Remove the local `latest` tag without deleting the shared files: `docker rmi alpine:latest`. Check
with `docker images` — `alpine:3.19` still works, because `rmi` on a tag only removes the pointer.

## Success Criteria

- You can explain what a tag is and why `latest` drifts.
- You always write a version tag in Dockerfiles and compose files.

## Next up

S1.2.2 — Where do images come from? A quick tour of Docker Hub and private registries.
