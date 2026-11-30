## Situation

A graph in the on-call channel: the worker container's memory climbs a little every hour. Six hours
in, the host runs out of memory and the kernel starts killing things. Last month this "fixed itself"
after a restart. It is not fixed. It is a leak, and leaks have owners.

## Your Task

1. Watch the memory grow with your own eyes (compressed: minutes, not six hours).
2. Prove the trend with repeated samples.
3. Contain the blast radius: cap the container's memory so the HOST can never die from it again.

## How Experts Think

A leak that ends in an OOM is two problems: the app bug (slow to fix) and the unbounded container
(fast to fix). Fix the fast one first.
