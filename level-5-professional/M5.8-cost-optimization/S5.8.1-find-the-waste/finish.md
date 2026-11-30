## What Actually Happened

- Docker keeps everything: stopped containers, untagged images, orphaned volumes.
- `docker system df` shows it; prune and targeted `rm` remove it.
- Cleaning is safe when it is targeted, dangerous when it is blind.

## Why This Matters

Waste grows one forgotten experiment at a time. A monthly five-minute prune habit — plus volumes
that get deleted with their project — keeps the bill flat without anyone thinking about it.

## Break It

Run `docker system prune -a -f` on a machine with your only copy of an app image. It is gone.
"Prune" deletes what is unused, and "unused" is judged at that moment — keep release images in a
registry, not on every laptop.

## Think About This

Add to your calendar: `docker system df` once a week. When the number grows without a reason, find
out why that day — never when the invoice arrives.
