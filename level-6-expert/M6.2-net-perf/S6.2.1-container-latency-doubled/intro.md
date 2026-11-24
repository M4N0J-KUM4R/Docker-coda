## Situation

Monitoring says: requests between your API container and the cache container take twice as long as last week. Same hosts, same images, same network. A teammate wants to "just restart everything". Before anyone touches anything: measure, find, then fix.

## Your Task

1. Measure the latency between two containers so you have numbers, not feelings.
2. Find the noisy neighbour stealing the shared CPU.
3. Fix it with a CPU limit and prove the latency came back.

## What You Already Know

From S6.1.2 — Exit Code 137 — What Does That Even Mean? — you already know:

- `docker rm -f s612-victim 2>/dev/null`
- `docker inspect -f 'oom={{.State.OOMKilled}} exit={{.State.ExitCode}}' s612-victim`
- `docker rm -f s612-victim`


## How Experts Think

Performance problems have a suspect list: CPU, memory, disk, network. Measure one at a time. The one that explains the numbers is your answer.
