## What Actually Happened

- Tagged images can always be run again — rollback is one command.
- Untagged old builds are gone: that is why teams get stuck during incidents.
- Roll back FIRST. Debug later, when nothing is on fire.

## Why This Matters

Every deploy can fail. The difference between a five-minute incident and a five-hour one is usually
not skill — it is whether the last good version was kept within reach.

## Break It

Delete the v1 tag (`docker rmi s561-app:v1`) and try to roll back again. You cannot. This pain is
why registries keep old versions and why "we always rebuild from latest" is a red flag.

## Think About This

Where does your team keep the last good build? If the answer is "nowhere", fix that this week: tag
releases, push them to a registry, and never delete the previous one.
