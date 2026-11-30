## Situation

The server is gasping: memory at 99%, random containers dying. Somebody's app leaks — but which? And
is anything actually broken yet? The kernel's OOM killer will pick victims _soon_; you want to pick
the culprit _first_.

## Your Task

Use `docker stats`, `docker inspect` and kernel evidence to find the memory eater, then cage it and
prove the fix.
